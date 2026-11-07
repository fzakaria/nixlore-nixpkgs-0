From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] radicle-desktop: fix build
Date: Sat, 07 Nov 2026 15:32:34 +0000
Message-ID: <584537.patch.30ecb016dcbc@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/30ecb016dcbc66ebd57dc52331bc1914b1be6e0c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index de887448533b..802dc464958c 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -9,6 +9,7 @@
   fetchNpmDeps,
   npmHooks,
   lib,
+  libgit2,
   libsoup_3,
   nodejs,
   openssh,
@@ -83,6 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     glib
     gtk3
+    libgit2
     libsoup_3
     openssl
   ]
