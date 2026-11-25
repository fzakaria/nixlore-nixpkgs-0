From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.elpaca: 0-unstable-2025-11-06 -> 0.2.0-unstable-2026-10-31
Date: Wed, 25 Nov 2026 16:04:40 +0000
Message-ID: <593144.patch.941d6ccc9fad@nixpkgs.nixlore.dev>
In-Reply-To: <593144@nixpkgs.nixlore.dev>
References: <593144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593144/commits/941d6ccc9fadfe55cfdbf9824b9121a2dfb381f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/elpaca/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
index 30dbcff62663..046a3975b4f4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
@@ -8,13 +8,13 @@
 
 melpaBuild {
   pname = "elpaca";
-  version = "0-unstable-2025-11-06";
+  version = "0.2.0-unstable-2026-10-31";
 
   src = fetchFromGitHub {
     owner = "progfolio";
     repo = "elpaca";
-    rev = "b5ef5f19ac1224853234c9acdac0ec9ea1c440a1";
-    hash = "sha256-EZ9emYTweRZzMKxZu9nbAaGgE2tInaL7KCKvJ5TaD0g=";
+    rev = "c16559abef25f0210b36dc1c789d2632d1b39d7f";
+    hash = "sha256-6IDhYtKGOnhHZ5D5hjxNFUXS5hcC/4Dhhygel+kniNs=";
   };
 
   nativeBuildInputs = [ git ];
