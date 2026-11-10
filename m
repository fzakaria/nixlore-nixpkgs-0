From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnix: fix build with system oniguruma
Date: Tue, 10 Nov 2026 16:13:52 +0000
Message-ID: <586218.patch.675e89a439f9@nixpkgs.nixlore.dev>
In-Reply-To: <586218@nixpkgs.nixlore.dev>
References: <586218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586218/commits/675e89a439f92a71f966b8c8c719a5cfa4204392
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnix/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/om/omnix/package.nix b/pkgs/by-name/om/omnix/package.nix
index 014334cc9b93..47a5972a4c3e 100644
--- a/pkgs/by-name/om/omnix/package.nix
+++ b/pkgs/by-name/om/omnix/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   installShellFiles,
   openssl,
+  oniguruma,
   cachix,
   versionCheckHook,
   nix-update-script,
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    oniguruma
     openssl
   ];
 
