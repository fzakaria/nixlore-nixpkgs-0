From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine-full: 12.6.0 -> 12.6.1
Date: Fri, 28 Aug 2026 07:51:59 +0000
Message-ID: <557286.patch.ffd89fadb5dd@nixpkgs.nixlore.dev>
In-Reply-To: <557286@nixpkgs.nixlore.dev>
References: <557286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557286/commits/ffd89fadb5ddd98cab51fc57a370c788a874cce0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index d6982db05622..6ec5e1edc731 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.6.0";
+  version = "12.6.1";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-MXe4pkKXZno3n+s69kBbE8U2QJzkbXEuoSM+ntH4e5o=";
+    hash = "sha256-dt43aM3RBv9UzcuqJcVjlx7kHqF7Eamw/9VXPSsCXAA=";
   };
 
   enableParallelBuilding = true;
