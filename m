From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] commitlint: add kangazero as maintainer
Date: Mon, 05 Oct 2026 05:05:11 +0000
Message-ID: <570381.patch.b088d0950d79@nixpkgs.nixlore.dev>
In-Reply-To: <570381@nixpkgs.nixlore.dev>
References: <570381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570381/commits/b088d0950d79575ae2877cebdd106ff4d44dee2d
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitlint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/commitlint/package.nix b/pkgs/by-name/co/commitlint/package.nix
index 023e8b2974b7..591dcddf1d7f 100644
--- a/pkgs/by-name/co/commitlint/package.nix
+++ b/pkgs/by-name/co/commitlint/package.nix
@@ -104,6 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://commitlint.js.org/";
     license = lib.licenses.mit;
     mainProgram = "commitlint";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kangazero ];
   };
 })
