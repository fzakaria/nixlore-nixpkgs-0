From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] vimPlugins.snacks-nvim: 2.31.0-unstable-2026-05-25 -> 2.32.0
Date: Thu, 10 Dec 2026 10:51:36 +0000
Message-ID: <600281.patch.01050d521764@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/01050d5217647e4833e1ef6bfb0f0140cbe7520a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/folke/snacks.nvim/releases/tag/v2.32.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e6dee9d58c5d..ffdc8eca435d 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16678,12 +16678,12 @@ final: prev: {
 
   snacks-nvim = buildVimPlugin {
     pname = "snacks.nvim";
-    version = "2.31.0-unstable-2026-05-25";
+    version = "2.32.0";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "snacks.nvim";
-      rev = "882c996cf28183f4d63640de0b4c02ec886d01f2";
-      hash = "sha256-gU0XjCcnmZNwZ/erukA8miBiMKaSsSiInLtiv+OyEJI=";
+      tag = "v2.32.0";
+      hash = "sha256-N51wrhRFnQRDo7f99I8kY/8E6yOdNIq1Q0HRPjnc2gU=";
     };
     meta.homepage = "https://github.com/folke/snacks.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
