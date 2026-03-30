From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_eog:_47.0_=E2=86=92_49.1?=
Date: Mon, 30 Mar 2026 12:58:58 +0000
Message-ID: <504985.patch.5356bc597631@nixpkgs.nixlore.dev>
In-Reply-To: <504985@nixpkgs.nixlore.dev>
References: <504985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504985/commits/5356bc597631560c0021f6379e95612f015d500d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/eog/-/compare/47.0...49.1
(cherry picked from commit 30116f6aaf892b84773b4547ab51f9fd012cf8c2)
---
 pkgs/by-name/eo/eog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eo/eog/package.nix b/pkgs/by-name/eo/eog/package.nix
index 6aa92c5c3492..66970fd86564 100644
--- a/pkgs/by-name/eo/eog/package.nix
+++ b/pkgs/by-name/eo/eog/package.nix
@@ -34,7 +34,7 @@
 
 stdenv.mkDerivation rec {
   pname = "eog";
-  version = "47.0";
+  version = "49.1";
 
   outputs = [
     "out"
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/eog/${lib.versions.major version}/eog-${version}.tar.xz";
-    hash = "sha256-217b9SJNdRJqe32O5OknKi8wqVMzHVuvbT88DODL3mY=";
+    hash = "sha256-+t0S4UupzSvmmJ37zvQAAWRbY0QM7tjgSGewdYewZtw=";
   };
 
   patches = [
