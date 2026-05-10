From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmp: 4.2.0 -> 4.3.0
Date: Sun, 10 May 2026 12:36:50 +0000
Message-ID: <518687.patch.4b85bbcd3872@nixpkgs.nixlore.dev>
In-Reply-To: <518687@nixpkgs.nixlore.dev>
References: <518687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518687/commits/4b85bbcd387256718c92de5bdceaad9e307cf939
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmp/package.nix b/pkgs/by-name/xm/xmp/package.nix
index 7a181ad6a670..967bf1989869 100644
--- a/pkgs/by-name/xm/xmp/package.nix
+++ b/pkgs/by-name/xm/xmp/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xmp";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "libxmp";
     repo = "xmp-cli";
     rev = "${pname}-${version}";
-    hash = "sha256-037k1rFjGR6XFtr08bzs4zVz+GyUGuuutuWFlNEuATA=";
+    hash = "sha256-bHepVTkh7Gu8ea/WW5bY7zTiqYWpENlsPqsMV+4WVT4=";
   };
 
   nativeBuildInputs = [
