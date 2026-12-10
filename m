From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-l-theme: 2.0.11 -> 2.0.13
Date: Thu, 10 Dec 2026 12:47:17 +0000
Message-ID: <600333.patch.0b859e0983a1@nixpkgs.nixlore.dev>
In-Reply-To: <600333@nixpkgs.nixlore.dev>
References: <600333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600333/commits/0b859e0983a1bb42be102281ccc332c1e9278579
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint-l-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-theme/package.nix b/pkgs/by-name/mi/mint-l-theme/package.nix
index 418e9c5a00af..197d7d36a0d0 100644
--- a/pkgs/by-name/mi/mint-l-theme/package.nix
+++ b/pkgs/by-name/mi/mint-l-theme/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mint-l-theme";
-  version = "2.0.11";
+  version = "2.0.13";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-theme";
     tag = finalAttrs.version;
-    hash = "sha256-fShC/lGQSaJtlecGLaYuCPDOLX5jOxBn4erC7DzKNOk=";
+    hash = "sha256-mT0dgxSRzL1kfTYNEIKVsI5XbYwAgh0/CtwSDTqgdbk=";
   };
 
   nativeBuildInputs = [
