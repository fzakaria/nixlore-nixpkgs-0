From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cgal_5: add strictDeps and structuredAttrs
Date: Sun, 23 Aug 2026 23:25:35 +0000
Message-ID: <555893.patch.fd87e0d2db18@nixpkgs.nixlore.dev>
In-Reply-To: <555893@nixpkgs.nixlore.dev>
References: <555893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555893/commits/fd87e0d2db18a126fb946b77952a2f6c2c0c1a9b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgal/5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cg/cgal/5.nix b/pkgs/by-name/cg/cgal/5.nix
index 9810a46160c6..d06d1734056b 100644
--- a/pkgs/by-name/cg/cgal/5.nix
+++ b/pkgs/by-name/cg/cgal/5.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FcdDyzldGghVuQYlJfOuDNQEhkiaz+fOFFfDcQqzQRE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   # note: optional component libCGAL_ImageIO would need zlib and opengl;
   #   there are also libCGAL_Qt{3,4} omitted ATM
   buildInputs = [
