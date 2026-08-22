From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.volvocarsapi: 0.4.3 -> 0.4.4
Date: Sat, 22 Aug 2026 00:30:15 +0000
Message-ID: <555258.patch.a1acbfe93e70@nixpkgs.nixlore.dev>
In-Reply-To: <555258@nixpkgs.nixlore.dev>
References: <555258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555258/commits/a1acbfe93e705e85cff5a8307d96777e19154546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thomasddn/volvo-cars-api/releases/tag/v0.4.4
---
 pkgs/development/python-modules/volvocarsapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
index 7b766bc312ae..843d7bcc54e4 100644
--- a/pkgs/development/python-modules/volvocarsapi/default.nix
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "volvocarsapi";
-  version = "0.4.3";
+  version = "0.4.4";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "thomasddn";
     repo = "volvo-cars-api";
     tag = "v${version}";
-    hash = "sha256-GC2vktTFWh4z/sO+2hhsVKInSl5GQCtzq4q0YtfkfKg=";
+    hash = "sha256-8ASR7IE84Hrv+u4ORULMTSgBnn7TMIKwzFKiKWhQLIg=";
   };
 
   nativeBuildInputs = [
