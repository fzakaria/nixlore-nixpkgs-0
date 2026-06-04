From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: 1.31.1 -> 1.31.2
Date: Thu, 04 Jun 2026 07:00:17 +0000
Message-ID: <527862.patch.4a083bdf0b6c@nixpkgs.nixlore.dev>
In-Reply-To: <527862@nixpkgs.nixlore.dev>
References: <527862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527862/commits/4a083bdf0b6ca4a063c7b48712c2c12669a1cde4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/libinput/libinput/-/compare/1.31.1...1.31.2
(cherry picked from commit 27f3d1d43594a67b5975f67972fcf34739d4be0c)
---
 pkgs/development/libraries/libinput/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 5a878bdc7d5d..552065098bc1 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -53,7 +53,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libinput";
-  version = "1.31.1";
+  version = "1.31.2";
 
   outputs = [
     "bin"
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     owner = "libinput";
     repo = "libinput";
     rev = version;
-    hash = "sha256-9Ko97vJyo4a9NUF7omqHTwzVV02sJ2EqpDIh+nPeLwk=";
+    hash = "sha256-qHcLiJ5Fa+/tbBmvI8FFBJYC7C3VHcBNWusseZAkuCU=";
   };
 
   nativeBuildInputs = [
