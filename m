From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgconf-lite: run tests
Date: Mon, 30 Nov 2026 23:08:01 +0000
Message-ID: <595840.patch.7e76e895063b@nixpkgs.nixlore.dev>
In-Reply-To: <595840@nixpkgs.nixlore.dev>
References: <595840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595840/commits/7e76e895063beb9b3d3c90cd7f6ebd101861aa9b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgconf-lite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pk/pkgconf-lite/package.nix b/pkgs/by-name/pk/pkgconf-lite/package.nix
index d76207f4191c..0324d0d7d4ef 100644
--- a/pkgs/by-name/pk/pkgconf-lite/package.nix
+++ b/pkgs/by-name/pk/pkgconf-lite/package.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
     "PKG_DEFAULT_PATH=/no-pkg-default-path"
   ];
 
+  doCheck = true;
+
   installPhase = ''
     runHook preInstall
     install -Dm644 pkg.m4 $out/share/aclocal/pkg.m4
