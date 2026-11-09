From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alistral: add system deps
Date: Mon, 09 Nov 2026 09:42:50 +0000
Message-ID: <585344.patch.87bf0ff89cce@nixpkgs.nixlore.dev>
In-Reply-To: <585344@nixpkgs.nixlore.dev>
References: <585344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585344/commits/87bf0ff89ccee0068453db9c79456890d32a3a4b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alistral/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/al/alistral/package.nix b/pkgs/by-name/al/alistral/package.nix
index b159d738ad8d..7e0c5554b9e8 100644
--- a/pkgs/by-name/al/alistral/package.nix
+++ b/pkgs/by-name/al/alistral/package.nix
@@ -6,6 +6,9 @@
   nix-update-script,
   pkg-config,
   openssl,
+  aws-lc,
+  sqlite,
+  zstd,
   installShellFiles,
   writableTmpDirAsHomeHook,
 }:
@@ -39,6 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    aws-lc
+    sqlite
+    zstd
   ];
 
   # Wants to create config file where it s not allowed
