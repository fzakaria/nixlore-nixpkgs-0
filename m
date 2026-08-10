From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mustang-cli: 2.24.0 -> 2.25.0
Date: Mon, 10 Aug 2026 14:53:28 +0000
Message-ID: <551169.patch.80a555935120@nixpkgs.nixlore.dev>
In-Reply-To: <551169@nixpkgs.nixlore.dev>
References: <551169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551169/commits/80a55593512070245de281b8aa4bd035f0ac7175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mustang-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
index 4809ea3bf584..ceb2cc16953f 100644
--- a/pkgs/by-name/mu/mustang-cli/package.nix
+++ b/pkgs/by-name/mu/mustang-cli/package.nix
@@ -19,20 +19,20 @@ let
   };
 in
 maven.buildMavenPackage (finalAttrs: {
-  version = "2.24.0";
+  version = "2.25.0";
   pname = "mustang-cli";
 
   src = fetchFromGitHub {
     owner = "ZUGFeRD";
     repo = "mustangproject";
     tag = "core-${finalAttrs.version}";
-    hash = "sha256-hNsVVG0OJlshv0J8l6TYtoFCaPKVQrv6U8HO/I6whBo=";
+    hash = "sha256-0DUcKwL/CY3nhvwwJ9AzwOAIJVh6fmneMD05xIo5JMM=";
   };
 
   strictDeps = true;
   __structuredAttrs = true;
 
-  mvnHash = "sha256-JjhKHcnLO6OZ6VAI7fFpvS90TK6yOVhX0wk4vrnbFFo=";
+  mvnHash = "sha256-0oXoZQjJzXc6DdsoeKjpEpBn9ypqdmIeHOJNcAcdk7A=";
 
   nativeBuildInputs = [
     makeWrapper
