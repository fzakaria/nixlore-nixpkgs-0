From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] awscli: mention AWS CLI v1 in meta.description
Date: Thu, 05 Nov 2026 11:39:25 +0000
Message-ID: <583585.patch.9e45acc84cd3@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585/commits/9e45acc84cd38c1ca1ee98c6560e7522e068f5ae
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 240790063659..210ab4437c92 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -78,7 +78,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     homepage = "https://aws.amazon.com/cli/";
     changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
-    description = "Unified tool to manage your AWS services";
+    description = "Unified tool to manage your AWS services (AWS CLI v1)";
     license = lib.licenses.asl20;
     mainProgram = "aws";
     maintainers = with lib.maintainers; [ anthonyroussel ];
