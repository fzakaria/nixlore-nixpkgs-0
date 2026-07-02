From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnat-bootstrap: add sempiternal-aurora as maintainer
Date: Thu, 02 Jul 2026 10:46:12 +0000
Message-ID: <537768.patch.05aafd47a5e6@nixpkgs.nixlore.dev>
In-Reply-To: <537768@nixpkgs.nixlore.dev>
References: <537768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537768/commits/05aafd47a5e6249b47098cca22c5c5e800e6306e
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gnat-bootstrap/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index ef7ed876e583..a0ba3013efc0 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -231,7 +231,10 @@ stdenv.mkDerivation (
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
