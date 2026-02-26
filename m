From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbluray: 1.4.0 -> 1.4.1
Date: Thu, 26 Feb 2026 00:37:07 +0000
Message-ID: <494201.patch.5029d90e690d@nixpkgs.nixlore.dev>
In-Reply-To: <494201@nixpkgs.nixlore.dev>
References: <494201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494201/commits/5029d90e690d78255a5bb184f326bdbd6677a60b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index e1ccd4ee4894..cd1e5798a971 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libbluray";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchurl {
     url = "https://get.videolan.org/libbluray/${version}/libbluray-${version}.tar.xz";
-    hash = "sha256-d5N7rwfq3aSysxHPOvTFAmnS6jFlBB9YQ9lkdsTJJ3c=";
+    hash = "sha256-drXcQAl/KNyk67AJyY7VEyGyknRT91zHLPdKzQm59Ek=";
   };
 
   postPatch =
