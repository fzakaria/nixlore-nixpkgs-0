From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpng: enable structuredAttrs
Date: Fri, 02 Oct 2026 12:39:30 +0000
Message-ID: <569430.patch.d132803b22b1@nixpkgs.nixlore.dev>
In-Reply-To: <569430@nixpkgs.nixlore.dev>
References: <569430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569430/commits/d132803b22b12477cb4c5954107ad8bba59d920a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpng/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libpng/package.nix b/pkgs/by-name/li/libpng/package.nix
index 8e7c0a4b5c2a..80f4ad766816 100644
--- a/pkgs/by-name/li/libpng/package.nix
+++ b/pkgs/by-name/li/libpng/package.nix
@@ -56,6 +56,8 @@ stdenv'.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description =
       "Official reference implementation for the PNG file format" + whenPatched " with animation patch";
