From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: 3.47.0 -> 3.48.0
Date: Sun, 22 Nov 2026 11:22:00 +0000
Message-ID: <591711.patch.291b1c0373d8@nixpkgs.nixlore.dev>
In-Reply-To: <591711@nixpkgs.nixlore.dev>
References: <591711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591711/commits/291b1c0373d864d745b26eb852a2e5314e090170
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slackapi/python-slack-sdk/compare/v3.47.0...v3.48.0

Changelog: https://github.com/slackapi/python-slack-sdk/releases/tag/v3.48.0
---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index d2d8c6d19166..0d8ac56ec16b 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-sdk";
-  version = "3.47.0";
+  version = "3.48.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yRfdJ8Ypmp93xffN6IiZpqBhWH0ChzFmY6WBKT4DoXg=";
+    hash = "sha256-GgJ3jiVtK7ytwRGS59biOU8vVffzd+hkHA9umob2t4k=";
   };
 
   build-system = [ setuptools ];
