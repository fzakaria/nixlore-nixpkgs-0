From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/42] clojupyter: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:03 +0000
Message-ID: <522846.patch.b22e8a77b722@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/b22e8a77b722f812f7a22a60880d37f94c8ec516
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/jupyter-kernels/clojupyter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
index ee081737e355..d54485a20f53 100644
--- a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
@@ -53,7 +53,7 @@ let
       dontInstall = true;
 
       buildPhase = ''
-        convert ./resources/clojupyter/assets/logo-64x64.png -resize ${size}x${size} $out
+        magick ./resources/clojupyter/assets/logo-64x64.png -resize ${size}x${size} $out
       '';
 
       inherit meta;
