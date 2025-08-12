From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faissWithCuda: 1.11.0 -> 1.12.0
Date: Tue, 12 Aug 2025 21:47:37 +0000
Message-ID: <433213.patch.d4cfeea15e0a@nixpkgs.nixlore.dev>
In-Reply-To: <433213@nixpkgs.nixlore.dev>
References: <433213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433213/commits/d4cfeea15e0a352225eca507bd2ded7ea23ed685
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faiss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index d8bbc97f50af..3941e85d9a03 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -25,7 +25,7 @@
 
 let
   pname = "faiss";
-  version = "1.11.0";
+  version = "1.12.0";
 
   inherit (cudaPackages) flags backendStdenv;
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${version}";
-    hash = "sha256-N8UkL+KS9Da6RtaHI9pY5gAzFtTSMJ9R5h4RSX9b1Ro=";
+    hash = "sha256-VYryu70qu3JA0euPSD2xp2oJcACr7gXvssyZs1VBnSU=";
   };
 
   nativeBuildInputs = [
