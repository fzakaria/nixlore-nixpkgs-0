From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: 1.0.22-unstable-2026-08-13 -> 1.0.22-unstable-2026-09-28
Date: Wed, 16 Sep 2026 02:55:18 +0000
Message-ID: <563754.patch.694dbe2661e6@nixpkgs.nixlore.dev>
In-Reply-To: <563754@nixpkgs.nixlore.dev>
References: <563754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563754/commits/694dbe2661e612609e3701112852e58c24f79268
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsodium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index 5aa9fe0dcec9..eef03b5648f1 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
-  version = "1.0.22-unstable-2026-08-13";
+  version = "1.0.22-unstable-2026-09-28";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
-    rev = "2c61b499e7cea2d873a9afee220c946601f78beb";
-    hash = "sha256-BvGMNKDzpWkD7oCheoWr9jJXngEHw1KsF2CqniT2X78=";
+    rev = "9dcaa81943641565585482c20f2a211200aa1d89";
+    hash = "sha256-QQlxeUgQDdFweGqsUOso+II64zMfjmmB2sUuF3Vu53o=";
   };
 
   outputs = [
