From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.pkgs.requests-ratelimiter: 0.7.0 -> 0.8.0
Date: Sun, 08 Feb 2026 08:09:53 +0000
Message-ID: <488243.patch.83c868c860d5@nixpkgs.nixlore.dev>
In-Reply-To: <488243@nixpkgs.nixlore.dev>
References: <488243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488243/commits/83c868c860d5c64b6d860b8f66cddb3ac77a1fa4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JWCook/requests-ratelimiter/compare/v0.7.0...v0.8.0

Changelog: https://github.com/JWCook/requests-ratelimiter/blob/refs/tags/v0.8.0/HISTORY.md
---
 .../python-modules/requests-ratelimiter/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/requests-ratelimiter/default.nix b/pkgs/development/python-modules/requests-ratelimiter/default.nix
index 7b54cbdb4a19..d945b9c869af 100644
--- a/pkgs/development/python-modules/requests-ratelimiter/default.nix
+++ b/pkgs/development/python-modules/requests-ratelimiter/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pyrate-limiter,
   pytestCheckHook,
   requests-mock,
@@ -12,17 +12,17 @@
 
 buildPythonPackage rec {
   pname = "requests-ratelimiter";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JWCook";
     repo = "requests-ratelimiter";
     tag = "v${version}";
-    hash = "sha256-DS4BzS8AD4axniyV6jVYXWZ6cQLvMPp8tdGoBhYu51o=";
+    hash = "sha256-/fyZ+fjboAw97FPI6TgcjHRUAJbdNomvh7xJqTrTmuY=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     pyrate-limiter
