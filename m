From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgf3: 3.1.11a -> 3.1.12
Date: Sun, 02 Aug 2026 02:32:25 +0000
Message-ID: <548296.patch.15b7b8817d65@nixpkgs.nixlore.dev>
In-Reply-To: <548296@nixpkgs.nixlore.dev>
References: <548296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548296/commits/15b7b8817d653bb16cb3df40da243efdec7366a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgf3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgf3/package.nix b/pkgs/by-name/pg/pgf3/package.nix
index 7f9a96a1ab60..38de0cec4edf 100644
--- a/pkgs/by-name/pg/pgf3/package.nix
+++ b/pkgs/by-name/pg/pgf3/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "pgf";
-  version = "3.1.11a";
+  version = "3.1.12";
 
   src = fetchFromGitHub {
     owner = "pgf-tikz";
     repo = "pgf";
     tag = finalAttrs.version;
-    hash = "sha256-+OxQ7sf5qh9hiVdCapJOUUwxDNsbvCXZEupN52wqldE=";
+    hash = "sha256-rn1C/KlFA3zjKa7wQpSUE0Bg407rNxbk+d4C0bf9EVc=";
   };
 
   dontConfigure = true;
