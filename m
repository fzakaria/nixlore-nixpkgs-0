From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmocka: 1.1.7 -> 1.1.8
Date: Sun, 17 Aug 2025 05:39:03 +0000
Message-ID: <434382.patch.0c8c38432b49@nixpkgs.nixlore.dev>
In-Reply-To: <434382@nixpkgs.nixlore.dev>
References: <434382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434382/commits/0c8c38432b49fd9b164f83ed0fe1b2a9049d63d1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/cmocka/cmocka/-/blob/cmocka-1.1.8/ChangeLog
---
 pkgs/by-name/cm/cmocka/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cm/cmocka/package.nix b/pkgs/by-name/cm/cmocka/package.nix
index 74de381fbe52..2bb7d843df4c 100644
--- a/pkgs/by-name/cm/cmocka/package.nix
+++ b/pkgs/by-name/cm/cmocka/package.nix
@@ -7,12 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cmocka";
-  majorVersion = "1.1";
-  version = "${majorVersion}.7";
+  version = "1.1.8";
 
   src = fetchurl {
-    url = "https://cmocka.org/files/${majorVersion}/cmocka-${version}.tar.xz";
-    sha256 = "sha256-gQVw6wuNZIBDMfgrKf9Hx5DOnNaxY+mNR6SAcEfsrYI=";
+    url = "https://cmocka.org/files/${lib.versions.majorMinor version}/cmocka-${version}.tar.xz";
+    hash = "sha256-WENbVYdm1/THKboWO9867Di+07x2batoTjUm7Qqnx4A=";
   };
 
   patches = [
