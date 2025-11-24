From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.slack-sdk: 3.38.0 -> 3.39.0
Date: Mon, 24 Nov 2025 12:16:10 +0000
Message-ID: <464557.patch.0c94d2d9d84c@nixpkgs.nixlore.dev>
In-Reply-To: <464557@nixpkgs.nixlore.dev>
References: <464557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464557/commits/0c94d2d9d84c46f1153ce9b8a84aee919c09dfa5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slackapi/python-slack-sdk/compare/v3.38.0...v3.39.0

Changelog: https://github.com/slackapi/python-slack-sdk/releases/tag/v3.39.0
---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 531c74884d05..7ea9571a5e42 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "slack-sdk";
-  version = "3.38.0";
+  version = "3.39.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${version}";
-    hash = "sha256-g742nguE1hmwxRG2twDeJXNSGa14Pf29KzD7Gx6PQQM=";
+    hash = "sha256-c9MPcamxXPxWnj5OpJNME/PTHssOxOJP6zjSLu5cW7Y=";
   };
 
   build-system = [ setuptools ];
