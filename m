From: "Philip Hofstetter" <phofstetter@sensational.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php8*Extensions.imagick: 3.8.0 -> 3.8.1
Date: Sat, 21 Feb 2026 15:02:10 +0000
Message-ID: <492801.patch.f7a3571b1457@nixpkgs.nixlore.dev>
In-Reply-To: <492801@nixpkgs.nixlore.dev>
References: <492801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492801/commits/f7a3571b14571f21ed98ba7ab29e4cffef986960
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://pecl.php.net/package-changelog.php?package=imagick&release=3.8.1
(cherry picked from commit dcedae9a367f4809c7d9d9cd7b80bb2bda7e303e)
---
 pkgs/development/php-packages/imagick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
index f3ed1d1d8e73..bea439c59417 100644
--- a/pkgs/development/php-packages/imagick/default.nix
+++ b/pkgs/development/php-packages/imagick/default.nix
@@ -11,8 +11,8 @@
 buildPecl {
   pname = "imagick";
 
-  version = "3.8.0";
-  sha256 = "sha256-vaZ0YchU8g1hBXgrdpxST8NziLddRIHZUWRNIWf/7sY=";
+  version = "3.8.1";
+  sha256 = "sha256-OjWHwKUkwX0NrZZzoWC5DNd26DaDhHThc7VJ7YZDUu4=";
 
   configureFlags = [ "--with-imagick=${imagemagick.dev}" ];
   nativeBuildInputs = [ pkg-config ];
