From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mustang-cli: 2.25.0 -> 2.26.0
Date: Sat, 29 Aug 2026 05:44:20 +0000
Message-ID: <557613.patch.432f848b4f44@nixpkgs.nixlore.dev>
In-Reply-To: <557613@nixpkgs.nixlore.dev>
References: <557613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557613/commits/432f848b4f4452866f623159cb4902bcd81aadb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mustang-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
index ceb2cc16953f..b7869b0c3dca 100644
--- a/pkgs/by-name/mu/mustang-cli/package.nix
+++ b/pkgs/by-name/mu/mustang-cli/package.nix
@@ -19,20 +19,20 @@ let
   };
 in
 maven.buildMavenPackage (finalAttrs: {
-  version = "2.25.0";
+  version = "2.26.0";
   pname = "mustang-cli";
 
   src = fetchFromGitHub {
     owner = "ZUGFeRD";
     repo = "mustangproject";
     tag = "core-${finalAttrs.version}";
-    hash = "sha256-0DUcKwL/CY3nhvwwJ9AzwOAIJVh6fmneMD05xIo5JMM=";
+    hash = "sha256-34wR6n/FAWRN7tL0pl+luc7RLER6Bsy0e03gSkoS1+4=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  mvnHash = "sha256-0oXoZQjJzXc6DdsoeKjpEpBn9ypqdmIeHOJNcAcdk7A=";
+  mvnHash = "sha256-zLXu0VY9F1jtoTZZ0Q/pswNK5nmjN4aCdvSTAoHQg6k=";
 
   nativeBuildInputs = [
     makeWrapper
