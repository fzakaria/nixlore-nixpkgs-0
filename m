From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] byzanz: fix version, homepage
Date: Mon, 27 Jul 2026 23:30:49 +0000
Message-ID: <546483.patch.9aed7d3f7f90@nixpkgs.nixlore.dev>
In-Reply-To: <546483@nixpkgs.nixlore.dev>
References: <546483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546483/commits/9aed7d3f7f90c02a79d6880608afe6fa6a54fb02
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/by/byzanz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/by/byzanz/package.nix b/pkgs/by-name/by/byzanz/package.nix
index a40f53ee2e59..c35d759f785a 100644
--- a/pkgs/by-name/by/byzanz/package.nix
+++ b/pkgs/by-name/by/byzanz/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation {
   pname = "byzanz";
-  version = "unstable-2016-03-12";
+  version = "0.2.1-unstable-2016-03-12";
 
   src = fetchgit {
     url = "https://gitlab.gnome.org/Archive/byzanz";
@@ -73,7 +73,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Tool to record a running X desktop to an animation suitable for presentation in a web browser";
-    homepage = "https://github.com/GNOME/byzanz";
+    homepage = "https://gitlab.gnome.org/Archive/byzanz";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ bot-wxt1221 ];
