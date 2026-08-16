From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio-cpp: 0.4.0 -> 0.6.0
Date: Sun, 16 Aug 2026 01:27:55 +0000
Message-ID: <553179.patch.bd50d03f1a12@nixpkgs.nixlore.dev>
In-Reply-To: <553179@nixpkgs.nixlore.dev>
References: <553179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553179/commits/bd50d03f1a122960a99b60de1512fbbf9b5cde48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minio-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minio-cpp/package.nix b/pkgs/by-name/mi/minio-cpp/package.nix
index 0751efcba691..12973f7cc5c0 100644
--- a/pkgs/by-name/mi/minio-cpp/package.nix
+++ b/pkgs/by-name/mi/minio-cpp/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minio-cpp";
-  version = "0.4.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "minio-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4XQapUPNacgwXOm64efxOJnhqBgeJt2pSoWKBzp7obc=";
+    hash = "sha256-Gu2UkTLoPVyk5Uho3H68d/L9/d9hxpQcKdsaTsxLJDc=";
   };
 
   postPatch = ''
