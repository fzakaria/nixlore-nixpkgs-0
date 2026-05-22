From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] tex: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:38 +0000
Message-ID: <522846.patch.168f33acb541@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/168f33acb541f89219c9979bf437313720f2eecf
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/nix/default.nix b/pkgs/tools/typesetting/tex/nix/default.nix
index 1d43b85cefc7..5423c787c03c 100644
--- a/pkgs/tools/typesetting/tex/nix/default.nix
+++ b/pkgs/tools/typesetting/tex/nix/default.nix
@@ -252,7 +252,7 @@ rec {
         fi
 
         mkdir -p $out
-        convert -units PixelsPerInch \
+        magick -units PixelsPerInch \
           -density 600 \
           -trim \
           -matte \
