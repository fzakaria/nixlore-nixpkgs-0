From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] timeshift: 26.11.0 -> 26.11.1
Date: Sun, 22 Nov 2026 15:05:47 +0000
Message-ID: <591760.patch.83de0dc1d6ae@nixpkgs.nixlore.dev>
In-Reply-To: <591760@nixpkgs.nixlore.dev>
References: <591760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591760/commits/83de0dc1d6ae122e96e4db4f592711e34f2e752d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/timeshift/compare/26.11.0...26.11.1
---
 pkgs/applications/backup/timeshift/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index 1b4b8cd4e25e..8a53aeba17e8 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timeshift";
-  version = "26.11.0";
+  version = "26.11.1";
   outputs = [
     "out"
     "man"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "timeshift";
     tag = finalAttrs.version;
-    hash = "sha256-MVBV6INYnZNQu2CFC1kcrOXOfA8l2zYpkg/dFctPOMc=";
+    hash = "sha256-HqwAOKPyOGZzqhrr16UsRCaJderqmngFUBkwgwi6If4=";
   };
 
   postPatch = ''
