From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/36] pgrok: update pnpm to 10
Date: Mon, 08 Jun 2026 14:30:44 +0000
Message-ID: <529548.patch.b4439a9d85f2@nixpkgs.nixlore.dev>
In-Reply-To: <529548@nixpkgs.nixlore.dev>
References: <529548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529548/commits/b4439a9d85f212af860d32e076893bb93733af0c
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgrok/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pg/pgrok/package.nix b/pkgs/by-name/pg/pgrok/package.nix
index f651f430a818..83d80c687ffd 100644
--- a/pkgs/by-name/pg/pgrok/package.nix
+++ b/pkgs/by-name/pg/pgrok/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
-  pnpm_9,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
 }:
@@ -31,7 +31,7 @@ buildGoModule {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_9
+    pnpm_10
   ];
 
   env.pnpmDeps = fetchPnpmDeps {
@@ -40,9 +40,9 @@ buildGoModule {
       version
       src
       ;
-    pnpm = pnpm_9;
-    fetcherVersion = 3;
-    hash = "sha256-D8UZoN0ZnjB8CXQiHmBZwBEt57XGb5SDLg61xxSqNus=";
+    pnpm = pnpm_10;
+    fetcherVersion = 4;
+    hash = "sha256-dH8IKC9NXrdizW4MZfPix7g2JCmMNUk41nccmloHEXk=";
   };
 
   vendorHash = "sha256-ob8s1jYL2+JGaqjCsM10jgirPiEyTY4U3IVVlHVdoGQ=";
