From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrbk: 0.32.6 -> 0.32.7
Date: Tue, 28 Jul 2026 06:18:45 +0000
Message-ID: <546559.patch.9e7ce790b4d6@nixpkgs.nixlore.dev>
In-Reply-To: <546559@nixpkgs.nixlore.dev>
References: <546559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546559/commits/9e7ce790b4d6756ad5a0ff1c1ef125b846e804a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrbk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btrbk/package.nix b/pkgs/by-name/bt/btrbk/package.nix
index 9673585883d4..a92344935f3b 100644
--- a/pkgs/by-name/bt/btrbk/package.nix
+++ b/pkgs/by-name/bt/btrbk/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "btrbk";
-  version = "0.32.6";
+  version = "0.32.7";
 
   src = fetchurl {
     url = "https://digint.ch/download/btrbk/releases/btrbk-${finalAttrs.version}.tar.xz";
-    sha256 = "AuKsZHyRhGMgLL5ge7lVV6T3/SNwaRJDM8VNpbK7t2s=";
+    sha256 = "f1PPVaAHVwyd5aHE+UbKc3L61eBXyLHJ16/CF2zDLNM=";
   };
 
   nativeBuildInputs = [
