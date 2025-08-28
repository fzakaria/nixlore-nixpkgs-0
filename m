From: "mesalon" <mesalondwas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-unity: Init at 21.08.2025
Date: Thu, 28 Aug 2025 03:33:58 +0000
Message-ID: <437767.patch.182a9442f753@nixpkgs.nixlore.dev>
In-Reply-To: <437767@nixpkgs.nixlore.dev>
References: <437767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437767/commits/182a9442f753761b1fed0f3922b38034aea9bded
X-GitHub-Login: mesalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 08bad542161d..546b31401694 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11712,6 +11712,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-unity = buildVimPlugin {
+    pname = "nvim-unity";
+    version = "2025-08-21";
+    src = fetchFromGitHub {
+      owner = "mesalon";
+      repo = "nvim-unity";
+      rev = "b10b791c09d35f7c6b3ecd2b0facb5ac9006dc50";
+      sha256 = "sha256-gVL+jCSUxEPALFmYXlOtTU5OjsXoxwSN3B91l6jfAm0=";
+    };
+    meta.homepage = "https://github.com/apyra/nvim-unity";
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-various-textobjs = buildVimPlugin {
     pname = "nvim-various-textobjs";
     version = "2025-08-11";
