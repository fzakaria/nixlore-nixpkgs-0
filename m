From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnupatch: adopt
Date: Thu, 01 Jan 2026 00:08:41 +0000
Message-ID: <475743.patch.60d8441ac0c3@nixpkgs.nixlore.dev>
In-Reply-To: <475743@nixpkgs.nixlore.dev>
References: <475743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475743/commits/60d8441ac0c3e1180dfc664b410d88569b6e9417
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gnupatch/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
index e370b1cb11f8..10fabf970bed 100644
--- a/pkgs/tools/text/gnupatch/default.nix
+++ b/pkgs/tools/text/gnupatch/default.nix
@@ -32,18 +32,14 @@ stdenv.mkDerivation rec {
   meta = {
     description = "GNU Patch, a program to apply differences to files";
     mainProgram = "patch";
-
     longDescription = ''
       GNU Patch takes a patch file containing a difference listing
       produced by the diff program and applies those differences to one or
       more original files, producing patched versions.
     '';
-
     homepage = "https://savannah.gnu.org/projects/patch";
-
     license = lib.licenses.gpl3Plus;
-
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
     platforms = lib.platforms.all;
   };
 }
