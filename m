From: "Logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] warp-terminal: 0.2025.09.24.08.11.stable_01 -> 0.2025.10.01.08.12.stable_02
Date: Sat, 04 Oct 2025 21:27:20 +0000
Message-ID: <448638.patch.d704f006e8d1@nixpkgs.nixlore.dev>
In-Reply-To: <448638@nixpkgs.nixlore.dev>
References: <448638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448638/commits/d704f006e8d1b5d29f19043ba6615448599dab06
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated to latest stable release with bug fixes and improvements
- Added logger as maintainer
---
 pkgs/by-name/wa/warp-terminal/package.nix   |  1 +
 pkgs/by-name/wa/warp-terminal/versions.json | 12 ++++++------
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index f8a2df07dd17..2b6f63153651 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -123,6 +123,7 @@ let
       imadnyc
       FlameFlag
       johnrtitor
+      logger
     ];
     platforms = platforms.darwin ++ [
       "x86_64-linux"
diff --git a/pkgs/by-name/wa/warp-terminal/versions.json b/pkgs/by-name/wa/warp-terminal/versions.json
index ca9fbc62b2f2..9446a4254825 100644
--- a/pkgs/by-name/wa/warp-terminal/versions.json
+++ b/pkgs/by-name/wa/warp-terminal/versions.json
@@ -1,14 +1,14 @@
 {
   "darwin": {
-    "hash": "sha256-5lSv9/RLHVu9rusUO2MEGDKCEjteNNOiOfhk9f35a78=",
-    "version": "0.2025.09.24.08.11.stable_01"
+    "hash": "sha256-H8XaO1HKN8L4yKuLd75mMIBm1TWe1guJPOkmg62YLKo=",
+    "version": "0.2025.10.01.08.12.stable_02"
   },
   "linux_x86_64": {
-    "hash": "sha256-Ho8xOs9hke5jiM0y4QVsaE9pUfbEc6rjbipxtGRp6Ec=",
-    "version": "0.2025.09.24.08.11.stable_01"
+    "hash": "sha256-19QnAg/ZQuPTEzkCaPb9FdBDnZ3tC06ppfoxr+O4q58=",
+    "version": "0.2025.10.01.08.12.stable_02"
   },
   "linux_aarch64": {
-    "hash": "sha256-rdCKoIf6CFltrkaCfGu1X644mhtPC9Z2u+w4msj6Jr4=",
-    "version": "0.2025.09.24.08.11.stable_01"
+    "hash": "sha256-aw+8SVk6Vp9vFKuf5YRZ4Y0mAn69oXhLffzztRAc9XM=",
+    "version": "0.2025.10.01.08.12.stable_02"
   }
 }
