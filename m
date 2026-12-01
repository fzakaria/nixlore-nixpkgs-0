From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] awscli: mention AWS CLI v1 in meta.description
Date: Tue, 01 Dec 2026 05:40:32 +0000
Message-ID: <595951.patch.7f8b73bedaec@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951/commits/7f8b73bedaec111cdebb3c96450030630cc26e52
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e45acc84cd38c1ca1ee98c6560e7522e068f5ae)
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
