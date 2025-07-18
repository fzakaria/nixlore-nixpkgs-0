From: "Jonas" <1020064+jfietz@user.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwig-studio: 5.3.8 -> 5.3.11
Date: Fri, 18 Jul 2025 11:37:14 +0000
Message-ID: <426350.patch.0603a0a1a29f@nixpkgs.nixlore.dev>
In-Reply-To: <426350@nixpkgs.nixlore.dev>
References: <426350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426350/commits/0603a0a1a29f93c0be3f97fb141a93418cb82c76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor version upgrade to fix https://github.com/NixOS/nixpkgs/issues/410805

(cherry picked from commit a82569c2c2a52585dd54a66573edc9c1ea9e1f6b)
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index b4918bcd7eb6..d22bcd4c193f 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -32,12 +32,12 @@
 
 stdenv.mkDerivation rec {
   pname = "bitwig-studio-unwrapped";
-  version = "5.3.8";
+  version = "5.3.11";
 
   src = fetchurl {
     name = "bitwig-studio-${version}.deb";
     url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
-    hash = "sha256-ccDgNsKskEsaL3G5ISZUMckvFosMALFzEzOM9D4/Xgo=";
+    hash = "sha256-8u8ljljHKGV6m2421vxYSiDTb1iyNLgP3DlLIEKuzXo=";
   };
 
   nativeBuildInputs = [
