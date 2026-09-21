From: "yushi" <git@yushi.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-mellow-themes: 0-unstable-2024-11-11 -> 0-unstable-2026-09-10
Date: Mon, 21 Sep 2026 11:25:43 +0000
Message-ID: <565508.patch.26f75c1174c3@nixpkgs.nixlore.dev>
In-Reply-To: <565508@nixpkgs.nixlore.dev>
References: <565508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565508/commits/26f75c1174c35a1128139a564a170171dd05ac3b
X-GitHub-Login: yushisora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-mellow-themes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-mellow-themes/package.nix b/pkgs/by-name/fc/fcitx5-mellow-themes/package.nix
index 736bcac619b5..2ebe510fc272 100644
--- a/pkgs/by-name/fc/fcitx5-mellow-themes/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mellow-themes/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "fcitx5-mellow-themes";
-  version = "0-unstable-2024-11-11";
+  version = "0-unstable-2026-09-10";
 
   src = fetchFromGitHub {
     owner = "sanweiya";
     repo = "fcitx5-mellow-themes";
-    rev = "9694953eb1bd6c9363cf9c76833347bfa5ffd886";
-    hash = "sha256-+wJOPUmUkR/uR9zdFyrV86D6nsYnC94zHXkEfjmAVjs=";
+    rev = "2c93b0ea3418a55c03f526d963c84a7ccde2c1e9";
+    hash = "sha256-y7Q7BgObG99l0+8UVn24TibmUK3Xdq+/1N/G4o9eYAY=";
   };
 
   nativeBuildInputs = [ jdupes ];
