From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcursor-viewer: 0-unstable-2026-07-26 -> 0-unstable-2026-09-20
Date: Mon, 21 Sep 2026 19:24:34 +0000
Message-ID: <565630.patch.2dde869e6593@nixpkgs.nixlore.dev>
In-Reply-To: <565630@nixpkgs.nixlore.dev>
References: <565630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565630/commits/2dde869e6593bc64b966055c4856c6165649678a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcursor-viewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xc/xcursor-viewer/package.nix b/pkgs/by-name/xc/xcursor-viewer/package.nix
index e57d39d76a6e..b85aa686db91 100644
--- a/pkgs/by-name/xc/xcursor-viewer/package.nix
+++ b/pkgs/by-name/xc/xcursor-viewer/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "xcursor-viewer";
-  version = "0-unstable-2026-07-26";
+  version = "0-unstable-2026-09-20";
 
   src = fetchFromGitHub {
     owner = "drizt";
     repo = "xcursor-viewer";
-    rev = "7ce7c1bbcfbc5543f4965e59e6ce496098319aeb";
-    hash = "sha256-e0FOkbPqkgZMxNHAosiORQv90sktQWIhMl96gZZrLoA=";
+    rev = "6e6c80ddd44498b052976871201ec75e09cc4e64";
+    hash = "sha256-vjKQRdZ6viqH9jP0roOSBtnDx59ZHQSoERipTNkbAKI=";
   };
 
   nativeBuildInputs = [
