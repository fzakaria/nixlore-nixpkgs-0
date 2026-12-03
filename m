From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/33] minio-cpp: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:34 +0000
Message-ID: <597230.patch.cddbe8f8ddeb@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/cddbe8f8ddebdc2fd9a780dba405edf94db70599
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minio-cpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mi/minio-cpp/package.nix b/pkgs/by-name/mi/minio-cpp/package.nix
index 0751efcba691..e85a4b218533 100644
--- a/pkgs/by-name/mi/minio-cpp/package.nix
+++ b/pkgs/by-name/mi/minio-cpp/package.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       cyrusknopf
-      drupol
       roquess
     ];
   };
