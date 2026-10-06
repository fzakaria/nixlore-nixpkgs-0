From: "jodizzle" <github.35h77@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-cooklang: init at 0-unstable-2024-01-24
Date: Tue, 06 Oct 2026 12:36:16 +0000
Message-ID: <570864.patch.01eb253008b0@nixpkgs.nixlore.dev>
In-Reply-To: <570864@nixpkgs.nixlore.dev>
References: <570864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570864/commits/01eb253008b0bf12b929ea88cf7be24cdc926f41
X-GitHub-Login: jodizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luizribeiro/vim-cooklang
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 7c540bc80614..913c2b3c8d21 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -20421,6 +20421,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-cooklang = buildVimPlugin {
+    pname = "vim-cooklang";
+    version = "0-unstable-2024-01-24";
+    src = fetchFromGitHub {
+      owner = "luizribeiro";
+      repo = "vim-cooklang";
+      rev = "ba334ed1668ddf82ad46beea5354aa6398093ec6";
+      hash = "sha256-vWlk7G1V4DLC0G0f3GLEG3JsvAwJ637CPocmMmFxQek=";
+    };
+    meta.homepage = "https://github.com/luizribeiro/vim-cooklang/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-cool = buildVimPlugin {
     pname = "vim-cool";
     version = "0-unstable-2025-02-19";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index eb5563617d0b..1e6988a37078 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1456,6 +1456,7 @@ https://github.com/flazz/vim-colorschemes/,,
 https://github.com/jonbri/vim-colorstepper/,,
 https://github.com/tpope/vim-commentary/,,
 https://github.com/luan/vim-concourse/,,
+https://github.com/luizribeiro/vim-cooklang/,,
 https://github.com/romainl/vim-cool/,,
 https://github.com/octol/vim-cpp-enhanced-highlight/,,
 https://github.com/mhinz/vim-crates/,,
