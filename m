From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] gnat-bootstrap: add sempiternal-aurora as maintainer
Date: Sat, 29 Aug 2026 00:48:31 +0000
Message-ID: <557566.patch.27698bf96f26@nixpkgs.nixlore.dev>
In-Reply-To: <557566@nixpkgs.nixlore.dev>
References: <557566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557566/commits/27698bf96f267d9cbff9f50a49a344bb9cf390cf
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05aafd47a5e6249b47098cca22c5c5e800e6306e)
---
 pkgs/development/compilers/gnat-bootstrap/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 9a6e728c9fcc..650bf5b37e40 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -283,7 +283,10 @@ stdenv.mkDerivation (
       description = "GNAT, the GNU Ada Translator";
       homepage = "https://www.gnu.org/software/gnat";
       license = lib.licenses.gpl3;
-      maintainers = with lib.maintainers; [ ethindp ];
+      maintainers = with lib.maintainers; [
+        ethindp
+        sempiternal-aurora
+      ];
       platforms = [
         "x86_64-linux"
         "x86_64-darwin"
