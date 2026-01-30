From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhighscore: 0-unstable-2025-12-06 -> 0-unstable-2026-01-28
Date: Fri, 30 Jan 2026 09:18:31 +0000
Message-ID: <485262.patch.5e3e762f5a48@nixpkgs.nixlore.dev>
In-Reply-To: <485262@nixpkgs.nixlore.dev>
References: <485262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485262/commits/5e3e762f5a482867fd8d8e4fde3f902b97130398
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhighscore/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libhighscore/package.nix b/pkgs/by-name/li/libhighscore/package.nix
index 47a8c87eeb4a..75caaf940edf 100644
--- a/pkgs/by-name/li/libhighscore/package.nix
+++ b/pkgs/by-name/li/libhighscore/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation {
   pname = "libhighscore";
-  version = "0-unstable-2025-12-06";
+  version = "0-unstable-2026-01-28";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "alicem";
     repo = "libhighscore";
-    rev = "6920d96b440ccfc070fc87c39c51beab8ac053bd";
-    hash = "sha256-JXfPLPHA3HwXRG6sT/5TSMbtU+BqBh/+ZVrzJxW0xLg=";
+    rev = "b22ff493501ba3b69529feadb91767a6a3dba050";
+    hash = "sha256-4Ozy0kAzC+VpC+wlIVyvvOYYON7E/GZFw9uNXpq3O5I=";
   };
 
   nativeBuildInputs = [
