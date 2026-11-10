From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cambia: remove unused arguments
Date: Tue, 10 Nov 2026 13:19:01 +0000
Message-ID: <586083.patch.2710ce2e7a67@nixpkgs.nixlore.dev>
In-Reply-To: <586083@nixpkgs.nixlore.dev>
References: <586083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586083/commits/2710ce2e7a677d50cb09edd6fe3913124902a362
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cambia/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/cambia/package.nix b/pkgs/by-name/ca/cambia/package.nix
index f7538b71f292..ab00e0cd0009 100644
--- a/pkgs/by-name/ca/cambia/package.nix
+++ b/pkgs/by-name/ca/cambia/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  cargo-tauri,
   fetchpatch,
   nix-update-script,
   openssl,
