From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfsort: 0.7.3 -> 0.7.5
Date: Sat, 31 Oct 2026 08:55:26 +0000
Message-ID: <581311.patch.635dc222c7f9@nixpkgs.nixlore.dev>
In-Reply-To: <581311@nixpkgs.nixlore.dev>
References: <581311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581311/commits/635dc222c7f9384eb0f54585faa6924d60807cf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfsort/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
index 850dfa6c15cd..9de8eea126f4 100644
--- a/pkgs/by-name/tf/tfsort/package.nix
+++ b/pkgs/by-name/tf/tfsort/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "tfsort";
-  version = "0.7.3";
+  version = "0.7.5";
 
   src = fetchFromGitHub {
     owner = "AlexNabokikh";
     repo = "tfsort";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nUIT/xkqkE3Y5aswhaeEZamH4rQ9V/iAhkZHEipEV68=";
+    hash = "sha256-7Pn0yAcJBEoX0Q5IAdm9vVfQ4vwd60okt4sily96PKA=";
   };
 
   vendorHash = "sha256-0+oHc2R9C7XEXgpH4VqtMgdOcI8yU6L5hF77PrEkDi4=";
