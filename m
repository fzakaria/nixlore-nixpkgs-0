From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio-cpp: 0.3.0 -> 0.4.0
Date: Wed, 27 May 2026 14:34:00 +0000
Message-ID: <524869.patch.27fc6197a770@nixpkgs.nixlore.dev>
In-Reply-To: <524869@nixpkgs.nixlore.dev>
References: <524869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524869/commits/27fc6197a770a54a736a607ac3b6639334829ffe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minio-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minio-cpp/package.nix b/pkgs/by-name/mi/minio-cpp/package.nix
index bb35f243f0fe..0751efcba691 100644
--- a/pkgs/by-name/mi/minio-cpp/package.nix
+++ b/pkgs/by-name/mi/minio-cpp/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minio-cpp";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "minio-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JKC9SYgb5+nQ3M5C6j6QLfltM+U18oaFrep4gOKPlCI=";
+    hash = "sha256-4XQapUPNacgwXOm64efxOJnhqBgeJt2pSoWKBzp7obc=";
   };
 
   postPatch = ''
