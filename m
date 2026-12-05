From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faissWithCuda: 1.16.0 -> 1.16.1
Date: Sat, 05 Dec 2026 02:42:12 +0000
Message-ID: <597769.patch.615ed0471967@nixpkgs.nixlore.dev>
In-Reply-To: <597769@nixpkgs.nixlore.dev>
References: <597769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597769/commits/615ed0471967474fdfa08b5c2ab574bd39418cf7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faiss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 0b8e79d06173..973df9859767 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "faiss";
-  version = "1.16.0";
+  version = "1.16.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u1CUvaSOaL0jyFul1NT3ZjB1BhMInaCMYWjanc1kYZ8=";
+    hash = "sha256-Iqa0Cx6N2eBCERAyjtJR9s8HQWWMqXZxNuy8DxS0O/Y=";
   };
 
   nativeBuildInputs = [
