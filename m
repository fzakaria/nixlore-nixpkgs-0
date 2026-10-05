From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meld: 3.24.0 -> 3.24.1
Date: Mon, 05 Oct 2026 20:15:59 +0000
Message-ID: <570611.patch.f729d0005331@nixpkgs.nixlore.dev>
In-Reply-To: <570611@nixpkgs.nixlore.dev>
References: <570611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570611/commits/f729d0005331c91287fc25ea9e5d3290ee90e480
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/meld/-/tags/3.24.1
---
 pkgs/by-name/me/meld/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meld/package.nix b/pkgs/by-name/me/meld/package.nix
index 3d7bc880e1f5..4be9a29fdd58 100644
--- a/pkgs/by-name/me/meld/package.nix
+++ b/pkgs/by-name/me/meld/package.nix
@@ -22,13 +22,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meld";
-  version = "3.24.0";
+  version = "3.24.1";
 
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/meld/${lib.versions.majorMinor finalAttrs.version}/meld-${finalAttrs.version}.tar.xz";
-    hash = "sha256-GfA2KX58iVFFFrzS5WGC2yuyuhO0hQiTwc5ZdEUBi5Q=";
+    hash = "sha256-Kd/uDYV7icL6Ta18n7nkhQbYveP3G2Y0eYZZ5ml8ax4=";
   };
 
   nativeBuildInputs = [
