From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zopfli: enable strictDeps
Date: Thu, 12 Nov 2026 18:12:08 +0000
Message-ID: <587294.patch.d49bb9769707@nixpkgs.nixlore.dev>
In-Reply-To: <587294@nixpkgs.nixlore.dev>
References: <587294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587294/commits/d49bb9769707cd6230ebbbba783f3f8d0226869a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zopfli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zo/zopfli/package.nix b/pkgs/by-name/zo/zopfli/package.nix
index b9556c4b6390..26036e165363 100644
--- a/pkgs/by-name/zo/zopfli/package.nix
+++ b/pkgs/by-name/zo/zopfli/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
     "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
