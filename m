From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shellharden: 4.3.1 -> 4.3.2
Date: Sun, 28 Jun 2026 00:33:35 +0000
Message-ID: <536158.patch.bf99c194cf5a@nixpkgs.nixlore.dev>
In-Reply-To: <536158@nixpkgs.nixlore.dev>
References: <536158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536158/commits/bf99c194cf5a17fd405d9884e34a9ebd7a92cb0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellharden/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shellharden/package.nix b/pkgs/by-name/sh/shellharden/package.nix
index ed8b2893195a..d6209dcd26b7 100644
--- a/pkgs/by-name/sh/shellharden/package.nix
+++ b/pkgs/by-name/sh/shellharden/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shellharden";
-  version = "4.3.1";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "anordal";
     repo = "shellharden";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-aBX3RXfDhlXVMV8aPO0pu3527nDoYrUDUbH6crWO/W8=";
+    sha256 = "sha256-brDqAxY36dl0xSDgzovq/mqvw3eRy+vkuLQozqPsDlc=";
   };
 
-  cargoHash = "sha256-kMY+esMOsQZC979jntcqF35KVJCBuNLXHb0WYOV5YHA=";
+  cargoHash = "sha256-RE1k9G3xKTJ0F79bKrhgS+5O30eqVnA3iLCc+CHfS2Y=";
 
   postPatch = "patchShebangs moduletests/run";
 
