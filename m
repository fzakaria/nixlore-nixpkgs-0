From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsystemtap: 5.3 -> 5.4
Date: Sat, 01 Nov 2025 12:44:02 +0000
Message-ID: <457537.patch.000cc2976101@nixpkgs.nixlore.dev>
In-Reply-To: <457537@nixpkgs.nixlore.dev>
References: <457537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457537/commits/000cc297610134e3d88a7b1a9703fa12c37c642a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsystemtap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsystemtap/package.nix b/pkgs/by-name/li/libsystemtap/package.nix
index f6a981062dec..8752788919f6 100644
--- a/pkgs/by-name/li/libsystemtap/package.nix
+++ b/pkgs/by-name/li/libsystemtap/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation {
   pname = "libsystemtap";
-  version = "5.3";
+  version = "5.4";
 
   src = fetchgit {
     url = "git://sourceware.org/git/systemtap.git";
-    rev = "release-5.3";
-    hash = "sha256-W9iJ+hyowqgeq1hGcNQbvPfHpqY0Yt2W/Ng/4p6asxc=";
+    rev = "release-5.4";
+    hash = "sha256-11ecQFiBaWOZcbS5Qqf/41heiJM1wSttx0eMoVQImZc=";
   };
 
   dontBuild = true;
