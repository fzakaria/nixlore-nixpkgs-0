From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zmqtt: 0.2.5 -> 0.2.6
Date: Fri, 13 Nov 2026 21:26:55 +0000
Message-ID: <587850.patch.0917e8502e6b@nixpkgs.nixlore.dev>
In-Reply-To: <587850@nixpkgs.nixlore.dev>
References: <587850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587850/commits/0917e8502e6b5ac6888a0c481aa82b6d0f1299cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/faststream-community/zMQTT/compare/v0.2.5...v0.2.6

Changelog: https://github.com/faststream-community/zMQTT/blob/refs/tags/v0.2.6/CHANGELOG.md
---
 pkgs/development/python-modules/zmqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zmqtt/default.nix b/pkgs/development/python-modules/zmqtt/default.nix
index 6dac163d430b..e2630a448150 100644
--- a/pkgs/development/python-modules/zmqtt/default.nix
+++ b/pkgs/development/python-modules/zmqtt/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zmqtt";
-  version = "0.2.5";
+  version = "0.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "faststream-community";
     repo = "zMQTT";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HMGLhrA6xRJu+OR4K4QJZM1HE4PRr7f3wegxVU5gsXc=";
+    hash = "sha256-oY6eXogzHQhnhUpy8vq1OieQfeRhOL2XSMvK5HdOGqc=";
   };
 
   postPatch = ''
