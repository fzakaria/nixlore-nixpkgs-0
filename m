From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddev: 1.25.4 -> 1.25.4
Date: Wed, 02 Sep 2026 16:28:43 +0000
Message-ID: <559200.patch.0d03df5d2e23@nixpkgs.nixlore.dev>
In-Reply-To: <559200@nixpkgs.nixlore.dev>
References: <559200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559200/commits/0d03df5d2e2327bcec37e32e657677d87e07a575
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index 9afe4d5c8d6f..a5e16396adee 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -20,13 +20,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "ddev";
-  version = "1.25.3";
+  version = "1.25.4";
 
   src = fetchFromGitHub {
     owner = "ddev";
     repo = "ddev";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IsFay9UqvRdllLzyQLg3YUPFlg6MugYVWRXxUpBV9n0=";
+    hash = "sha256-zib7Z6BjT4NaxoRskhOKoUivq8yT3bzAI1B8Bzcy2BI=";
   };
 
   postPatch = ''
