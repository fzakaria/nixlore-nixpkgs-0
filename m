From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: modernize
Date: Sun, 29 Nov 2026 04:14:52 +0000
Message-ID: <594878.patch.4f5b04364a2d@nixpkgs.nixlore.dev>
In-Reply-To: <594878@nixpkgs.nixlore.dev>
References: <594878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594878/commits/4f5b04364a2d7447191a1d43e66c7b172d8b125c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit e7a3b4239293c6e5bb01752606cb91bf452d5133)
---
 pkgs/by-name/wi/wivrn/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 60985cce8f8f..86e5ea73915e 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "wivrn";
     repo = "wivrn";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/kXgbku/4EeYY5YTwtY71csgxOP8bRACLqOvKXolg5g=";
   };
 
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   # Let's make sure our monado source revision matches what is used by WiVRn upstream
   postUnpack = ''
