From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twilio: 9.12.0 -> 9.13.0
Date: Mon, 09 Nov 2026 09:35:53 +0000
Message-ID: <585338.patch.0bf356b22495@nixpkgs.nixlore.dev>
In-Reply-To: <585338@nixpkgs.nixlore.dev>
References: <585338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585338/commits/0bf356b22495531c0703c4161319dc676fbeb3c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/twilio/twilio-python/compare/9.12.0...9.13.0

Changelog: https://github.com/twilio/twilio-python/blob/9.13.0/CHANGES.md
---
 pkgs/development/python-modules/twilio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
index 90f88b3e37d2..d503ed8d010b 100644
--- a/pkgs/development/python-modules/twilio/default.nix
+++ b/pkgs/development/python-modules/twilio/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "twilio";
-  version = "9.12.0";
+  version = "9.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twilio";
     repo = "twilio-python";
     tag = finalAttrs.version;
-    hash = "sha256-KLnrTbO3faYWAOdb6/RW4Nhtgy5R1gSV5My6h0VRPBs=";
+    hash = "sha256-OsxCflgraz3QjyOAOMANaP1ss/BJEo0fDi1oMToHv2U=";
   };
 
   # https://github.com/twilio/twilio-python/pull/919
