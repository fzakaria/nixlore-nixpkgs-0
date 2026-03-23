From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/64] diff2html-cli: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:08 +0000
Message-ID: <502781.patch.d394109e4597@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/d394109e4597e274f216385c000fb7bc5ab2473d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diff2html-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diff2html-cli/package.nix b/pkgs/by-name/di/diff2html-cli/package.nix
index a26764053efb..727767901f60 100644
--- a/pkgs/by-name/di/diff2html-cli/package.nix
+++ b/pkgs/by-name/di/diff2html-cli/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Generate pretty HTML diffs from unified and git diff output in your terminal";
     homepage = "https://diff2html.xyz#cli";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "diff2html";
   };
 })
