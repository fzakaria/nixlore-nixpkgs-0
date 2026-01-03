From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codegrab: 1.0.7 -> 1.1.0
Date: Sat, 03 Jan 2026 01:00:43 +0000
Message-ID: <476448.patch.469ec304b05c@nixpkgs.nixlore.dev>
In-Reply-To: <476448@nixpkgs.nixlore.dev>
References: <476448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476448/commits/469ec304b05c677fc6be375f8815c657295ae35b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codegrab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codegrab/package.nix b/pkgs/by-name/co/codegrab/package.nix
index d30d6cbe5de3..2dc47310289f 100644
--- a/pkgs/by-name/co/codegrab/package.nix
+++ b/pkgs/by-name/co/codegrab/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "codegrab";
-  version = "1.0.7";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "epilande";
     repo = "codegrab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gKxvPcAZ8TnECAs3iMkFfZKdaq8vkLz/T9MUBWk4MfQ=";
+    hash = "sha256-Krcjb8HEzaxHhJ+6blP1tuAvAHPKnHSNRrbJ8CHNPG4=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-u9pVOZOwK6xLdR4tlWN2eBoJZ2ziPEdJv78uCV0Suus=";
+  vendorHash = "sha256-/M51gagiJTLSUdUM+Rn96az2iDVj6nsevKcrq2sPzJA=";
 
   checkFlags = [
     "-skip=TestParseSizeString"
