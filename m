From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.sigtool: 0.2.2 -> 0.2.3
Date: Thu, 12 Nov 2026 10:52:35 +0000
Message-ID: <587121.patch.e7776c611a79@nixpkgs.nixlore.dev>
In-Reply-To: <587121@nixpkgs.nixlore.dev>
References: <587121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587121/commits/e7776c611a79aa3d06c2622e3ba8214d4a545de8
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the intel linux build.
---
 pkgs/os-specific/darwin/by-name/si/sigtool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
index 6c12ad7d93a2..093f671d8973 100644
--- a/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
+++ b/pkgs/os-specific/darwin/by-name/si/sigtool/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "sigtool";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "sigtool";
     rev = "v${version}";
-    sha256 = "sha256-czprDpXy+wflnzqIeCIqxwPewYIYv8xlKzRp6eEhcqw=";
+    sha256 = "sha256-bybUgdGArOPkhjIby58TGtwv1kOGgWi9MEL+Bb7SV8A=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Tool for working with embedded signatures in Mach-O files";
-    homepage = "https://github.com/thefloweringash/sigtool";
+    homepage = "https://github.com/nix-community/sigtool";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     mainProgram = "sigtool";
