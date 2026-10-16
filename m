From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fricas: 1.3.13 -> 1.4.0
Date: Fri, 16 Oct 2026 01:40:07 +0000
Message-ID: <574670.patch.917623cf8664@nixpkgs.nixlore.dev>
In-Reply-To: <574670@nixpkgs.nixlore.dev>
References: <574670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574670/commits/917623cf86648b812a0f23a48a68b9b5b5b8779d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fricas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fricas/package.nix b/pkgs/by-name/fr/fricas/package.nix
index 31bfcbd3a581..970f70aa891e 100644
--- a/pkgs/by-name/fr/fricas/package.nix
+++ b/pkgs/by-name/fr/fricas/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fricas";
-  version = "1.3.13";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "fricas";
     repo = "fricas";
     tag = finalAttrs.version;
-    hash = "sha256-vpClJwB91pCgc6DWy0I2XTfSWkt+7nEAkUK9zz4qh4A=";
+    hash = "sha256-v4/zVgrwQZ4fnuLXDip164UKsLDzN99KfP2R0URumyE=";
   };
 
   buildInputs = [
