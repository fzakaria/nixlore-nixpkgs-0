From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fasttransport: 0.0.2 -> 0.0.4
Date: Thu, 03 Sep 2026 16:18:49 +0000
Message-ID: <559574.patch.44b8446daa61@nixpkgs.nixlore.dev>
In-Reply-To: <559574@nixpkgs.nixlore.dev>
References: <559574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559574/commits/44b8446daa617dc6e918095d52d3f3e7b387ccb9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fasttransport/compare/0.0.2...0.0.4

Changelog: https://github.com/AnswerDotAI/fasttransport/blob/refs/tags/0.0.4/CHANGELOG.md
---
 pkgs/development/python-modules/fasttransport/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fasttransport/default.nix b/pkgs/development/python-modules/fasttransport/default.nix
index c80efebd028c..7544133ba364 100644
--- a/pkgs/development/python-modules/fasttransport/default.nix
+++ b/pkgs/development/python-modules/fasttransport/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fasttransport";
-  version = "0.0.2";
+  version = "0.0.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "AnswerDotAI";
     repo = "fasttransport";
     tag = finalAttrs.version;
-    hash = "sha256-Vc3RFhIDd/P5lR3+UmyQjzNxsxoHXv3PvapInBfpszk=";
+    hash = "sha256-t0Kc/w6BTQ1l3esnGam0sY1m3/W6C00ruYsmIfNwaWA=";
   };
 
   build-system = [
