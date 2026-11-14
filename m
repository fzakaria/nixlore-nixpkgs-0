From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: 3.46.0 -> 3.47.0
Date: Sat, 14 Nov 2026 09:16:22 +0000
Message-ID: <588036.patch.19a725aa07f9@nixpkgs.nixlore.dev>
In-Reply-To: <588036@nixpkgs.nixlore.dev>
References: <588036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588036/commits/19a725aa07f9ba3c15d00ce0a071cae36461e1a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slackapi/python-slack-sdk/compare/v3.46.0...v3.47.0

Changelog: https://github.com/slackapi/python-slack-sdk/releases/tag/v3.47.0
---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index db02c73517b6..8dad46def125 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-sdk";
-  version = "3.46.0";
+  version = "3.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tf6D991dhzbYE5rs6DAOmAg0nnASIgtbGsgQpFtdnqA=";
+    hash = "sha256-yRfdJ8Ypmp93xffN6IiZpqBhWH0ChzFmY6WBKT4DoXg=";
   };
 
   build-system = [ setuptools ];
