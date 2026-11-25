From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] timeshift: 26.11.1 -> 26.11.2
Date: Wed, 25 Nov 2026 13:00:33 +0000
Message-ID: <593056.patch.da42cd55221e@nixpkgs.nixlore.dev>
In-Reply-To: <593056@nixpkgs.nixlore.dev>
References: <593056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593056/commits/da42cd55221ee029cf200aa065327c554ff989d5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/timeshift/compare/26.11.1...26.11.2
---
 pkgs/applications/backup/timeshift/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index 8a53aeba17e8..da16495f4ab3 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timeshift";
-  version = "26.11.1";
+  version = "26.11.2";
   outputs = [
     "out"
     "man"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "timeshift";
     tag = finalAttrs.version;
-    hash = "sha256-HqwAOKPyOGZzqhrr16UsRCaJderqmngFUBkwgwi6If4=";
+    hash = "sha256-u4PulKq39WCNplfK8A8hkDnFtCH5gCDMmZ8dzbpgUHs=";
   };
 
   postPatch = ''
