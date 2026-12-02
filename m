From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: add libseccomp dependency
Date: Wed, 02 Dec 2026 18:59:02 +0000
Message-ID: <596762.patch.91c3981348d9@nixpkgs.nixlore.dev>
In-Reply-To: <596762@nixpkgs.nixlore.dev>
References: <596762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596762/commits/91c3981348d9347143667716ecdf108e9cbea807
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-db/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index e71caafac480..b02fb5518f7e 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -13,6 +13,7 @@
   libiconv,
   libiconvReal,
   libpipeline,
+  libseccomp,
   libtool,
   makeWrapper,
   nix-update-script,
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libpipeline
+    libseccomp
     gdbm
     groff
     libiconv'
