From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slack-sdk: 3.48.0 -> 3.49.0
Date: Fri, 04 Dec 2026 11:10:40 +0000
Message-ID: <597464.patch.da346ee51436@nixpkgs.nixlore.dev>
In-Reply-To: <597464@nixpkgs.nixlore.dev>
References: <597464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597464/commits/da346ee51436e90a3010879dbbbca80fb9e23870
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slackapi/python-slack-sdk/compare/v3.48.0...v3.49.0

Changelog: https://github.com/slackapi/python-slack-sdk/releases/tag/v3.49.0
---
 pkgs/development/python-modules/slack-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slack-sdk/default.nix b/pkgs/development/python-modules/slack-sdk/default.nix
index 0d8ac56ec16b..37131f3f4a4d 100644
--- a/pkgs/development/python-modules/slack-sdk/default.nix
+++ b/pkgs/development/python-modules/slack-sdk/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "slack-sdk";
-  version = "3.48.0";
+  version = "3.49.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slackapi";
     repo = "python-slack-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GgJ3jiVtK7ytwRGS59biOU8vVffzd+hkHA9umob2t4k=";
+    hash = "sha256-PxWDxC1Ny/PlIl3u50qO1hFDTKuTH6hPNaza+OhESoM=";
   };
 
   build-system = [ setuptools ];
