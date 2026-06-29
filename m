From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] pulumi, pulumi-python, python3Packages.pulumi: add nicoo as maintainer
Date: Mon, 29 Jun 2026 15:13:09 +0000
Message-ID: <536699.patch.25f9933883dc@nixpkgs.nixlore.dev>
In-Reply-To: <536699@nixpkgs.nixlore.dev>
References: <536699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536699/commits/25f9933883dcf0ea1506b48fa60b7349cb922307
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix                       | 3 ++-
 pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix | 1 +
 pkgs/development/python-modules/pulumi/default.nix       | 1 +
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 2815f7ccdd66..bf0dd8db26b7 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -235,9 +235,10 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "pulumi";
     maintainers = with lib.maintainers; [
-      veehaitch
+      nicoo
       tie
       untio11
+      veehaitch
     ];
   };
 })
diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
index 55bcdf612649..fb2483779a2d 100644
--- a/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
+++ b/pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix
@@ -55,6 +55,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "pulumi-language-python";
     maintainers = with lib.maintainers; [
+      nicoo
       tie
       untio11
     ];
diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 8ddb8fc8ecc4..76185c5042d6 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -117,6 +117,7 @@ buildPythonPackage {
     homepage = "https://www.pulumi.com";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
+      nicoo
       tie
       untio11
     ];
