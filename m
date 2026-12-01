From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] awscli2: mention AWS CLI v2 in meta.description
Date: Tue, 01 Dec 2026 05:40:33 +0000
Message-ID: <595951.patch.268266a9077d@nixpkgs.nixlore.dev>
In-Reply-To: <595951@nixpkgs.nixlore.dev>
References: <595951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595951/commits/268266a9077dd584e80c3c3a69d173cde4ad2e9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9785dbff6a5a7cec215933792d2a4b85b3b381f)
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
