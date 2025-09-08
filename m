From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fstl: 0.11.0 -> 0.11.1
Date: Mon, 08 Sep 2025 00:45:53 +0000
Message-ID: <441081.patch.3bde2f954c0f@nixpkgs.nixlore.dev>
In-Reply-To: <441081@nixpkgs.nixlore.dev>
References: <441081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441081/commits/3bde2f954c0fce45c2a6ac6131023d273d88fe84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fstl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fstl/package.nix b/pkgs/by-name/fs/fstl/package.nix
index e5c9dfdd8e48..b658864ce2c3 100644
--- a/pkgs/by-name/fs/fstl/package.nix
+++ b/pkgs/by-name/fs/fstl/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation rec {
   pname = "fstl";
-  version = "0.11.0";
+  version = "0.11.1";
 
   nativeBuildInputs = [
     cmake
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     owner = "fstl-app";
     repo = "fstl";
     rev = "v" + version;
-    hash = "sha256-6V1L5aUZQl4zAkXD7yY8Ap0+QXgogQNxaTyZAxHFqM4=";
+    hash = "sha256-puDYXANiyTluSlmnT+gnNPA5eCcw0Ny6md6Ock6pqLc=";
   };
 
   meta = with lib; {
