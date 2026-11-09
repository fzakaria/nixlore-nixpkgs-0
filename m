From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.datatypes: 1.6.0 -> 1.6.2
Date: Mon, 09 Nov 2026 11:49:16 +0000
Message-ID: <585409.patch.b8dce3fd5991@nixpkgs.nixlore.dev>
In-Reply-To: <585409@nixpkgs.nixlore.dev>
References: <585409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585409/commits/b8dce3fd59913bd69c6d28fbd6c1dfc0bd4e89b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/datatypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/datatypes/default.nix b/pkgs/development/octave-modules/datatypes/default.nix
index 0c55d0a09dbb..83e12339fd3a 100644
--- a/pkgs/development/octave-modules/datatypes/default.nix
+++ b/pkgs/development/octave-modules/datatypes/default.nix
@@ -10,13 +10,13 @@
 
 buildOctavePackage rec {
   pname = "datatypes";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "pr0m1th3as";
     repo = "datatypes";
     tag = "release-${version}";
-    hash = "sha256-TqGn8fOS/n3/MyusX6N7zU3R9GkPocf3IJs7yzCjFok=";
+    hash = "sha256-pwIpg3FukJ9vtQMyagadJcXqBwJVdKreZRCwZCg8Hqk=";
   };
 
   nativeOctavePkgTestInputs = [
