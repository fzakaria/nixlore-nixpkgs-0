From: =?utf-8?q?Moritz_B=C3=B6hme?= <git-207b3e3a@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-surround-wk: init at 2026-06-11
Date: Thu, 17 Sep 2026 13:53:23 +0000
Message-ID: <564216.patch.6ae571b185f4@nixpkgs.nixlore.dev>
In-Reply-To: <564216@nixpkgs.nixlore.dev>
References: <564216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564216/commits/6ae571b185f4ff10f4346603c374f9b4930eea57
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 14a78fd0e267..2935db17ee58 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13871,6 +13871,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-surround-wk = buildVimPlugin {
+    pname = "nvim-surround-wk";
+    version = "1.0.0-unstable-2026-06-11";
+    src = fetchFromGitHub {
+      owner = "gregorias";
+      repo = "nvim-surround-wk";
+      rev = "d8f4058cab1f0a4805e0e9f7e1415607681265f6";
+      hash = "sha256-41RttsqCI9y3ID7h8tmlcRmNtA9WNjyKp9R7ISLghjQ=";
+    };
+    meta.homepage = "https://github.com/gregorias/nvim-surround-wk/";
+    meta.license = getLicenseFromSpdxId "GPL-3.0-only";
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-teal-maker = buildVimPlugin {
     pname = "nvim-teal-maker";
     version = "0-unstable-2022-04-09";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0547218c3f45..181ac2bfdb8f 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -989,6 +989,7 @@ https://github.com/ishan9299/nvim-solarized-lua/,,
 https://github.com/prismatic-koi/nvim-sops/,,
 https://github.com/chrisgrieser/nvim-spider/,,
 https://github.com/kylechui/nvim-surround/,main,
+https://github.com/gregorias/nvim-surround-wk/,main,
 https://github.com/svermeulen/nvim-teal-maker/,,
 https://github.com/norcalli/nvim-terminal.lua/,,
 https://github.com/klen/nvim-test/,,
