From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] xv: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:25 +0000
Message-ID: <568021.patch.856f22377a18@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/856f22377a18e8a067661619a71c07d2605e1fe0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xv/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xv/xv/package.nix b/pkgs/by-name/xv/xv/package.nix
index bf7257646780..c91c501d9a66 100644
--- a/pkgs/by-name/xv/xv/package.nix
+++ b/pkgs/by-name/xv/xv/package.nix
@@ -41,7 +41,8 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Classic image viewer and editor for X";
     homepage = "http://www.trilon.com/xv/";
-    license = {
+    license = lib.licenses.mkLicense {
+      shortName = "xv";
       fullName = "XV License";
       url = "https://github.com/jasper-software/xv/blob/main/src/README";
       free = false;
