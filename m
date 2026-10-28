From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-ls: 0.39.0 -> 0.39.1
Date: Wed, 28 Oct 2026 13:08:42 +0000
Message-ID: <580044.patch.229bd972aa4c@nixpkgs.nixlore.dev>
In-Reply-To: <580044@nixpkgs.nixlore.dev>
References: <580044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580044/commits/229bd972aa4c35d69230546cf9dedbe14765028a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terraform-ls/package.nix b/pkgs/by-name/te/terraform-ls/package.nix
index e67a0207758c..c706ce60c75d 100644
--- a/pkgs/by-name/te/terraform-ls/package.nix
+++ b/pkgs/by-name/te/terraform-ls/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "terraform-ls";
-  version = "0.39.0";
+  version = "0.39.1";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "terraform-ls";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cZjK2c1v/6v5klcSBNnDmIVditGn6Dm6PTizv0Up30w=";
+    hash = "sha256-9h5DqKZrs0MBEhCk8Bwt3pxK9+bSMUzWseH2BIrMwc4=";
   };
 
-  vendorHash = "sha256-8Gy4MlGrE0zs/MkB6wopYPa0nM86BxeaUHpgGxjtksQ=";
+  vendorHash = "sha256-jk0xaiFxGUbR7SlXvWezpmjhxK19mK7OLdAfRQviFgs=";
 
   ldflags = [
     "-s"
