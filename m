From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.denote-nvim: init at 0.2-unstable-2026-10-07
Date: Fri, 09 Oct 2026 21:00:22 +0000
Message-ID: <572242.patch.9321f7766ee8@nixpkgs.nixlore.dev>
In-Reply-To: <572242@nixpkgs.nixlore.dev>
References: <572242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572242/commits/9321f7766ee85933ee444e61af80b88325cda4b9
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index b50aa7db8340..6d17c1b3272c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -108,6 +108,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  denote-nvim = buildVimPlugin {
+    pname = "denote.nvim";
+    version = "0.2-unstable-2026-10-07";
+    src = fetchFromGitHub {
+      owner = "cvigilv";
+      repo = "denote.nvim";
+      rev = "3476238c315838da2d10b749290bb0cec37265a1";
+      hash = "sha256-cULpXw3/X9+b7kbAWKCfa4FrwnGt/i0q+6IrFU1gxao=";
+    };
+    meta.homepage = "https://github.com/cvigilv/denote.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   DoxygenToolkit-vim = buildVimPlugin {
     pname = "DoxygenToolkit.vim";
     version = "0.2.13";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1e6988a37078..41befcdc7f4e 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -6,6 +6,7 @@ https://github.com/chrisbra/CheckAttach/,,
 https://github.com/vim-scripts/Colour-Sampler-Pack/,,
 https://github.com/CopilotC-Nvim/CopilotChat.nvim/,,
 https://github.com/whonore/Coqtail/,,
+https://github.com/cvigilv/denote.nvim/,main,
 https://github.com/vim-scripts/DoxygenToolkit.vim/,,
 https://github.com/numToStr/FTerm.nvim/,,
 https://github.com/antoinemadec/FixCursorHold.nvim/,,
