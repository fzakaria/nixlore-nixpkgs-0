From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty-themes: 0-unstable-2026-07-10 -> 0-unstable-2026-08-31
Date: Thu, 03 Sep 2026 05:58:46 +0000
Message-ID: <559384.patch.dded7fe3cfaf@nixpkgs.nixlore.dev>
In-Reply-To: <559384@nixpkgs.nixlore.dev>
References: <559384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559384/commits/dded7fe3cfafb659d5cde1a3fce48edfc6948257
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty-themes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kitty-themes/package.nix b/pkgs/by-name/ki/kitty-themes/package.nix
index 9a9adbc49bef..ffb89413fe2d 100644
--- a/pkgs/by-name/ki/kitty-themes/package.nix
+++ b/pkgs/by-name/ki/kitty-themes/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "kitty-themes";
-  version = "0-unstable-2026-07-10";
+  version = "0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
     repo = "kitty-themes";
-    rev = "e144651f75891cf4795ef1e7c24bb3e27c47aa06";
-    hash = "sha256-cl79/m3tGZzGXBuwcIIBxsewrcgaFK0R0VRlRiiw5yk=";
+    rev = "d3b12cd4a3fb5e78d12ffba37c5d0b7f41c9f9b3";
+    hash = "sha256-bh9I917KGgaNQaDD9W1xZUIPd3bwfnqiucZyZ+IjHh4=";
   };
 
   dontConfigure = true;
