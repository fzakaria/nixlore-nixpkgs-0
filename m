From: "farbzen" <dev@farbzen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.pentatonic-nvim: 0-unstable-2026-10-31 -> 0.2.0
Date: Fri, 06 Nov 2026 15:57:24 +0000
Message-ID: <584067.patch.52c78fcd449c@nixpkgs.nixlore.dev>
In-Reply-To: <584067@nixpkgs.nixlore.dev>
References: <584067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584067/commits/52c78fcd449c82ae15934dea189fd535d89658e5
X-GitHub-Login: farbzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 9defb50cb6c9..daed2da0e2c4 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15122,12 +15122,12 @@ final: prev: {
 
   pentatonic-nvim = buildVimPlugin {
     pname = "pentatonic.nvim";
-    version = "0-unstable-2026-10-31";
+    version = "0.2.0";
     src = fetchFromGitHub {
       owner = "farbzen";
       repo = "pentatonic.nvim";
-      rev = "fe3c350795baa9a7cabd1a9fa37198c6a4c30f05";
-      hash = "sha256-aahik42orj0OfyaSY43Ln14MaDosT92j8cWjUv6gyfI=";
+      tag = "v0.2.0";
+      hash = "sha256-uTggdO2ex1ryb9O/5T2p4Kq7+GKE4pvS7sOr42YPfDQ=";
     };
     meta.homepage = "https://github.com/farbzen/pentatonic.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
