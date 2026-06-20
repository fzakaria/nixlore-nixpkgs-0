From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waywall: 0.2026.02.06 -> 0.2026.06.13
Date: Sat, 20 Jun 2026 21:33:15 +0000
Message-ID: <533746.patch.8cfa5a97c7ec@nixpkgs.nixlore.dev>
In-Reply-To: <533746@nixpkgs.nixlore.dev>
References: <533746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533746/commits/8cfa5a97c7eca95409dbd2c0897792defcbd6b32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1ec94ffd9feeb4fff53b55a234a77d175a5e9e4)
---
 pkgs/by-name/wa/waywall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
index 34bb2ab1e72d..d553af94097d 100644
--- a/pkgs/by-name/wa/waywall/package.nix
+++ b/pkgs/by-name/wa/waywall/package.nix
@@ -19,13 +19,13 @@
 }:
 gcc15Stdenv.mkDerivation (finalAttrs: {
   pname = "waywall";
-  version = "0.2026.02.06";
+  version = "0.2026.06.13";
 
   src = fetchFromGitHub {
     owner = "tesselslate";
     repo = "waywall";
     tag = finalAttrs.version;
-    hash = "sha256-SlT7B01sAKE3n9HVnE+t9hcbQnr5qcCBsBAy4btN0mw=";
+    hash = "sha256-y4haKw4Z8wqtOT5eTEt/tUqbr4FoYf5EbH63uyTGDow=";
   };
 
   nativeBuildInputs = [
