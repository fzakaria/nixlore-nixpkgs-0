From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] libbfd: enable structuredAttrs
Date: Mon, 10 Aug 2026 12:10:18 +0000
Message-ID: <551108.patch.81d55a10b4d3@nixpkgs.nixlore.dev>
In-Reply-To: <551108@nixpkgs.nixlore.dev>
References: <551108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551108/commits/81d55a10b4d396b2e9b8d50ead5b1b6c607257aa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/binutils/libbfd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/binutils/libbfd.nix b/pkgs/development/tools/misc/binutils/libbfd.nix
index 443c90ef83c8..dcaa6e749280 100644
--- a/pkgs/development/tools/misc/binutils/libbfd.nix
+++ b/pkgs/development/tools/misc/binutils/libbfd.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation {
     inherit (binutils-unwrapped-all-targets) src dev plugin-api-header;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for manipulating containers of machine code";
     longDescription = ''
