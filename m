From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfaview: 9.22.10 -> 9.22.11
Date: Wed, 06 Aug 2025 09:45:23 +0000
Message-ID: <431401.patch.4b06f900ccd1@nixpkgs.nixlore.dev>
In-Reply-To: <431401@nixpkgs.nixlore.dev>
References: <431401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431401/commits/4b06f900ccd14e66965b0a4751ac5b5ad01962a0
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jan-Niklas Burfeind <git@aiyionpri.me>
---
 pkgs/by-name/al/alfaview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
index 4bf6432e714a..17369b6b3b67 100644
--- a/pkgs/by-name/al/alfaview/package.nix
+++ b/pkgs/by-name/al/alfaview/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation rec {
   pname = "alfaview";
-  version = "9.22.10";
+  version = "9.22.11";
 
   src = fetchurl {
     url = "https://assets.alfaview.com/stable/linux/deb/${pname}_${version}.deb";
-    hash = "sha256-xZnpi0xKdPuKera3bJYLjfKB9nwgFyBYQ5P7teTvyn8=";
+    hash = "sha256-b0aLGdncMwbVnPku6d8xYvX6ahJMoy9d6r9Y+RKtv2A=";
   };
 
   nativeBuildInputs = [
