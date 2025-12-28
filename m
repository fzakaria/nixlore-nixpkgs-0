From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fasm: add iamanaws as maintainer
Date: Sun, 28 Dec 2025 16:15:14 +0000
Message-ID: <474829.patch.dc6d5243d41a@nixpkgs.nixlore.dev>
In-Reply-To: <474829@nixpkgs.nixlore.dev>
References: <474829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474829/commits/dc6d5243d41a145b2ddc1f832995e9cd74e74a6b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Angel J <78835633+iamanaws@users.noreply.github.com>
---
 pkgs/development/compilers/fasm/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/fasm/bin.nix b/pkgs/development/compilers/fasm/bin.nix
index 2b496cfb1fa4..2d33d126edad 100644
--- a/pkgs/development/compilers/fasm/bin.nix
+++ b/pkgs/development/compilers/fasm/bin.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://flatassembler.net/download.php";
     license = lib.licenses.bsd2;
     mainProgram = "fasm";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.iamanaws ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
