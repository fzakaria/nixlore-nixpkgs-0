From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gperftools: 2.15 -> 2.17
Date: Thu, 07 Aug 2025 13:40:15 +0000
Message-ID: <431754.patch.16b3750d3aa9@nixpkgs.nixlore.dev>
In-Reply-To: <431754@nixpkgs.nixlore.dev>
References: <431754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431754/commits/16b3750d3aa9515d20d7fa4e70233a1431801f02
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gperftools/gperftools/issues?q=label%3Afixed-in-2.16+is%3Aclosed
https://github.com/gperftools/gperftools/issues?q=label%3A%22fixed-in-2.17%22%20

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/gp/gperftools/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gp/gperftools/package.nix b/pkgs/by-name/gp/gperftools/package.nix
index 6a4fe6e6af6c..2ec65b9116a7 100644
--- a/pkgs/by-name/gp/gperftools/package.nix
+++ b/pkgs/by-name/gp/gperftools/package.nix
@@ -10,21 +10,21 @@
 
 stdenv.mkDerivation rec {
   pname = "gperftools";
-  version = "2.15";
+  version = "2.17";
 
   src = fetchFromGitHub {
     owner = "gperftools";
     repo = "gperftools";
     rev = "gperftools-${version}";
-    sha256 = "sha256-3ibr8AHzo7txX1U+9oOWA60qeeJs/OGeevv+sgBwQa0=";
+    hash = "sha256-Tm+sYKwFSHAxOALgr9UGv7vBMlWqUymXsvNu7Sku6Kk=";
   };
 
   patches = [
     # Add the --disable-general-dynamic-tls configure option:
     # https://bugzilla.redhat.com/show_bug.cgi?id=1483558
     (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/gperftools/raw/f62d87a34f56f64fb8eb86727e34fbc2d3f5294a/f/gperftools-2.7.90-disable-generic-dynamic-tls.patch";
-      sha256 = "02falhpaqkl27hl1dib4yvmhwsddmgbw0krb46w31fyf3awb2ydv";
+      url = "https://src.fedoraproject.org/rpms/gperftools/raw/88ce8ee43a12b1a8146781a1b4d9abbd8df8af0e/f/gperftools-2.17-disable-generic-dynamic-tls.patch";
+      hash = "sha256-IOLUf9mCEA+fVSJKU94akcnXTIm7+t+S9cjBHsEDwFA=";
     })
   ];
 
