From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] terragrunt: update meta
Date: Fri, 21 Aug 2026 16:09:27 +0000
Message-ID: <555124.patch.dce52e95b642@nixpkgs.nixlore.dev>
In-Reply-To: <555124@nixpkgs.nixlore.dev>
References: <555124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555124/commits/dce52e95b64284adf14c8e4b4156a6d090bfb14a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index d000eadba10f..f801467c2002 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -130,9 +130,9 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    homepage = "https://terragrunt.gruntwork.io";
+    homepage = "https://terragrunt.com/";
     changelog = "https://github.com/gruntwork-io/terragrunt/releases/tag/v${finalAttrs.version}";
-    description = "Thin wrapper for Terraform that supports locking for Terraform state and enforces best practices";
+    description = "Terragrunt is a flexible orchestration tool that allows Infrastructure as Code written in OpenTofu/Terraform to scale";
     mainProgram = "terragrunt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
