From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xash: 0-unstable-2026-02-25 -> 0-unstable-2026-04-03
Date: Fri, 03 Apr 2026 20:49:38 +0000
Message-ID: <506397.patch.6b157b57dbe1@nixpkgs.nixlore.dev>
In-Reply-To: <506397@nixpkgs.nixlore.dev>
References: <506397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506397/commits/6b157b57dbe1ce639dac75db6601556805e3dd2f
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xash3d-fwgs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
index b317e9a375f6..1a2854c84a25 100644
--- a/pkgs/by-name/xa/xash3d-fwgs/package.nix
+++ b/pkgs/by-name/xa/xash3d-fwgs/package.nix
@@ -26,13 +26,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "xash3d-fwgs";
-  version = "0-unstable-2026-02-25";
+  version = "0-unstable-2026-04-03";
 
   src = fetchFromGitHub {
     owner = "FWGS";
     repo = "xash3d-fwgs";
-    rev = "2c004e6cb78f0b435f2923a5105c9df43130e337";
-    hash = "sha256-Bh0JaeDO/RrMSQKvqJGbmrQoG1aR7Q+5YnBEedARliU=";
+    rev = "255c9bcaed1cf02bc4c22276c8e39d5cdbfc0fb5";
+    hash = "sha256-xYlGy/JG0LdQbdJ3zU5Eqbl7kVtabDuS6bfUi8C/Bug=";
     postCheckout = ''
       cd $out/3rdparty
       git submodule update --init --recursive \
