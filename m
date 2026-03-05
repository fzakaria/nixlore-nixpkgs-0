From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 0.290.1 -> 0.291.0
Date: Thu, 05 Mar 2026 12:38:28 +0000
Message-ID: <496877.patch.e432ab3752b0@nixpkgs.nixlore.dev>
In-Reply-To: <496877@nixpkgs.nixlore.dev>
References: <496877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496877/commits/e432ab3752b0099c196b7df769b29d5f0b232a65
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 4b670236dbe4..2d04f58ee941 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "0.290.1";
+  version = "0.291.0";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KSwgEju6RRFV0B0dbnutZ/xgnBeSnPW6pyIQwBYg8Ew=";
+    hash = "sha256-sYDJBYhJ5TeNu45HR0aMxsr3YfxxqhjckC+g+sF+XTc=";
   };
 
   # Otherwise these tests fail asserting that the version is 0.0.0-dev
@@ -63,6 +63,7 @@ buildGoModule (finalAttrs: {
       "TestPatchWheel"
       # Requires HOME to be set
       "TestCacheDirEnvVar"
+      "TestClearWorkspaceClient"
     ]);
 
   nativeCheckInputs = [
