From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] awscli2: mention AWS CLI v2 in meta.description
Date: Thu, 05 Nov 2026 11:39:26 +0000
Message-ID: <583585.patch.e9785dbff6a5@nixpkgs.nixlore.dev>
In-Reply-To: <583585@nixpkgs.nixlore.dev>
References: <583585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583585/commits/e9785dbff6a5a7cec215933792d2a4b85b3b381f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 64bc0e4ca03e..1bd7cdfd935c 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -198,7 +198,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
-    description = "Unified tool to manage your AWS services";
+    description = "Unified tool to manage your AWS services (AWS CLI v2)";
     homepage = "https://aws.amazon.com/cli/";
     changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.asl20;
