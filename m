From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] waffle: fix homepage
Date: Fri, 25 Sep 2026 22:34:09 +0000
Message-ID: <566993.patch.f2a495e1d7c2@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/f2a495e1d7c268a5b7b7fdf558703a19420dc3ff
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waffle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waffle/package.nix b/pkgs/by-name/wa/waffle/package.nix
index a3330d6adab6..b44ff34a64fb 100644
--- a/pkgs/by-name/wa/waffle/package.nix
+++ b/pkgs/by-name/wa/waffle/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Cross-platform C library that allows one to defer selection of an OpenGL API and window system until runtime";
     mainProgram = "wflinfo";
-    homepage = "https://www.waffle-gl.org/";
+    homepage = "https://gitlab.freedesktop.org/mesa/waffle";
     license = lib.licenses.bsd2;
     inherit (libgbm.meta) platforms;
     maintainers = with lib.maintainers; [ Flakebi ];
