From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] vimPlugins: update on 2026-12-10
Date: Thu, 10 Dec 2026 10:51:39 +0000
Message-ID: <600281.patch.73bbd414a7fe@nixpkgs.nixlore.dev>
In-Reply-To: <600281@nixpkgs.nixlore.dev>
References: <600281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600281/commits/73bbd414a7fea1e7f5c330dca1361f847daed73b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 102 +++++++++---------
 1 file changed, 51 insertions(+), 51 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 3933d2bfacba..9a657666868c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-12-07";
+    version = "0-unstable-2026-12-09";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "29a31ff8c72c34590cac43af55e954cd9c19d830";
-      hash = "sha256-W2u7R12hOh8PB09p85Ck/IFhqvj5JNQJTulgwLPcif0=";
+      rev = "966d58c6cf5007a5ba3f668956a8a14c98aac34a";
+      hash = "sha256-tA+nbHyWB+VikMyl/FDI7aFJ2JhSM6p34c5jB9+dMw0=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -2702,12 +2702,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-10-27";
+    version = "0-unstable-2026-12-10";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "782a254c62a61af1d4febddd0d6dbc5ea414a027";
-      hash = "sha256-CYDvLIdRefRbK67NuX0YdKRYcffZ24ZEncP/7LZwnJk=";
+      rev = "9b6b06f80d22c16080cc2efd06c63e9fe852e609";
+      hash = "sha256-w6sV/hc6y22dJt204xQjsPb1NoHP1U/QBV1kD3/L8vk=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-12-02";
+    version = "0.0.82-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "ca719187af4244e92f632480a632a76a98691024";
-      hash = "sha256-H2Tpgt4BiP1hoDI2DsDHpYqVojaSsNtLkod58HL2nTg=";
+      rev = "125ffd15c0c98074a8ff16ca0caf08926ced7ed8";
+      hash = "sha256-wyUuSz/ukJ3VPFz+bMIqbqiV78jw7XfzvJ0rdyed6LY=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4059,12 +4059,12 @@ final: prev: {
 
   conform-nvim = buildVimPlugin {
     pname = "conform.nvim";
-    version = "9.1.0-unstable-2026-12-02";
+    version = "9.1.0-unstable-2026-12-09";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "conform.nvim";
-      rev = "3b3a6a296e1bb25ae31d7f41db53be7913a3ed82";
-      hash = "sha256-7Tqr/dUVjNHrQJmQMxil1orZqtpkI0bvvtgXZPVKTUU=";
+      rev = "a4938f667f36de219b97becb363c6d2296150ef2";
+      hash = "sha256-4DEh636DNtCnICt6j8OxUuvVFr+63lACRPm11zIfXn8=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/conform.nvim/";
@@ -4270,12 +4270,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-12-06";
+    version = "0-unstable-2026-12-09";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "85f3522c7923eadbaba6ac33b5b8a5b8687777d9";
-      hash = "sha256-0ZGm/HPkNoGvT3G15ZcuHIHMnhY+0Lq7sBTUZgUvzhY=";
+      rev = "fae0c35a40af1edd70099f3da384d08013b2b411";
+      hash = "sha256-CyZSdAqf9yJLT9GTEWF90ohuXUFWfdK6lIcJNZbqVXw=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -5870,11 +5870,11 @@ final: prev: {
 
   evergarden-nvim = buildVimPlugin {
     pname = "evergarden-nvim";
-    version = "0-unstable-2026-11-29";
+    version = "0-unstable-2026-12-08";
     src = fetchgit {
       url = "https://codeberg.org/evergarden/nvim";
-      rev = "414f209dbaa936a7e4d2b3a7bb6f31668d9a6488";
-      hash = "sha256-TF1BLK0C1AsFmw8mnF26p9NIQU50NoCIHLohFxov76I=";
+      rev = "574fddc3b4c8c42956b4f16d97d41e57db033a65";
+      hash = "sha256-mX8oZab023pIuN6bXOj71jbh9tH1LXMoTK1yIkUT/bQ=";
     };
     meta.homepage = "https://codeberg.org/evergarden/nvim";
     meta.license = unfree;
@@ -6879,11 +6879,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-12-05";
+    version = "1.1.0-unstable-2026-12-09";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "39547a091937d3184388a404cbc1642810f4f9a9";
-      hash = "sha256-TBgX1MG0d6OKsBnklkAjE4X6nMvYqRfsZcyKossHJZ8=";
+      rev = "5bee87b531b2787a654c7ae630c3ef1cb2ce8ea5";
+      hash = "sha256-E7K/pQKYJ4TaxO0eTBr+9trepi+s/IxlKgdD+7Nqea0=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -9539,12 +9539,12 @@ final: prev: {
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "0-unstable-2026-12-07";
+    version = "0-unstable-2026-12-08";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "9cb4a9dbef3d9a177b04f31bc46b7360b49bcfe3";
-      hash = "sha256-W+9j0wLpeiQf5F/k1Dm9D/ehFCMOG/K5uJKgXH4NqNo=";
+      rev = "4ebacf8139dea3e63ab8b047f60f7dd1a9a92623";
+      hash = "sha256-g6HFkca52JuG0JpGHaFul6z0ktXkqX7qzvY/8gHOVck=";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11304,12 +11304,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-12-07";
+    version = "1.4.0-unstable-2026-12-08";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "1d1d6ae44a4961b487d29f43aa25a4e28083cd02";
-      hash = "sha256-0+P+Y/QvUrbdmvSgswUrMapK6Oyj/MzV/5uq2FZeyoU=";
+      rev = "049d5311dd47388a0e4ea899ea36650cd3431a19";
+      hash = "sha256-G7Ft4oHZ3Kfaw2li9UUHWQ8PfF75ar+YaW/Vaya234k=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11388,12 +11388,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-12-07";
+    version = "3.0.0-unstable-2026-12-08";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "4d9306faffadbfc257faa7ef91c34e3a9dbdc878";
-      hash = "sha256-RyGb71WgMmWgdjI4gq7UmYhj+XbvDmYfYazwenp9hLY=";
+      rev = "0c367e58fd263505b97659343bbaa66abc0e6515";
+      hash = "sha256-cChGl68B+W4CJ0aF8bjIKnezW/IvosSB8YsIkRapFXY=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14071,12 +14071,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-12-05";
+    version = "0.10.0-unstable-2026-12-08";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "5cd21b87616e532f40c0dea11ec35b42e3301d17";
-      hash = "sha256-JPTnSI554BTEy/xlYHvS9Bwb1EBn4Q2foMtuLpo+RIo=";
+      rev = "a7250f678e38943f12cd72c6d962ad564626c0aa";
+      hash = "sha256-8gh5e999a6qPcdVouqFAxrNJ8s8ItYZCV8Jz4lsQqko=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14897,12 +14897,12 @@ final: prev: {
 
   overseer-nvim = buildVimPlugin {
     pname = "overseer.nvim";
-    version = "2.1.0-unstable-2026-12-02";
+    version = "2.1.0-unstable-2026-12-09";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "overseer.nvim";
-      rev = "cee39c5d6f28285ea739c036f62a220555b09d59";
-      hash = "sha256-bYpEMQjgt6tg905wExUQY63BqJoNWGtdhOCxNKVqREc=";
+      rev = "0c2e3e4d78ef2a816a994389146ffcdeebb8938c";
+      hash = "sha256-lUxuVztCRH5EIeMOwNJG//qoVq5ZrlbtCLsIiL3xbA0=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/overseer.nvim/";
@@ -15487,12 +15487,12 @@ final: prev: {
 
   profile-nvim = buildVimPlugin {
     pname = "profile.nvim";
-    version = "0-unstable-2025-03-05";
+    version = "0-unstable-2026-12-09";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "profile.nvim";
-      rev = "30433d7513f0d14665c1cfcea501c90f8a63e003";
-      hash = "sha256-2Mk6VbC+K/WhTWF+yHyDhQKJhTi2rpo8VJsnO7ofHXs=";
+      rev = "6eb67b714a0945776ef47528065093a552273231";
+      hash = "sha256-xs0stzisGNzF65gNE4+VBgK+2ixASDZRvbl01U9RAjw=";
     };
     meta.homepage = "https://github.com/stevearc/profile.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16019,12 +16019,12 @@ final: prev: {
 
   resession-nvim = buildVimPlugin {
     pname = "resession.nvim";
-    version = "1.2.1-unstable-2026-12-02";
+    version = "1.2.1-unstable-2026-12-09";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "resession.nvim";
-      rev = "f0baa900eb1a322b6ed118e611d151ce55cb9696";
-      hash = "sha256-xIQK24GY9WSTEQ0wCkaswqjkq3P4vuG6CjMRvPPmrx4=";
+      rev = "da1ae75c18a7ca833f3b09548c202dfd7f5bf4ac";
+      hash = "sha256-zEw+5aS0t1hY74jINVayA43zp5HqTzMAD5wsh72EcLs=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/resession.nvim/";
@@ -16495,12 +16495,12 @@ final: prev: {
 
   sidekick-nvim = buildVimPlugin {
     pname = "sidekick.nvim";
-    version = "2.3.0-unstable-2026-09-08";
+    version = "2.3.0-unstable-2026-12-08";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "sidekick.nvim";
-      rev = "3d80a47e6375f6d647c9695d3afea6fa1b3275df";
-      hash = "sha256-YV4QMU2I+6PwTVdjsh/1Z+WTeLW9spgpugccmsqpxRY=";
+      rev = "eceeccc458b7ffc5fb90da431cfd8d7fa49e56e1";
+      hash = "sha256-PCkOjb6aEcCFE2Ty7m34Lj8oLr4tSKlY4ll6rMwBEWc=";
     };
     meta.homepage = "https://github.com/folke/sidekick.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -18701,12 +18701,12 @@ final: prev: {
 
   trouble-nvim = buildVimPlugin {
     pname = "trouble.nvim";
-    version = "3.7.1-unstable-2025-10-31";
+    version = "3.7.1-unstable-2026-12-08";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "trouble.nvim";
-      rev = "bd67efe408d4816e25e8491cc5ad4088e708a69a";
-      hash = "sha256-6U/KWjvRMxWIxcsI2xNU/ltfgkaFG4E3BdzC7brK/DI=";
+      rev = "2013559c707ee997a205b29fb21cdde058bb9ad7";
+      hash = "sha256-iALK7rGZQwbPb+pAw5wqUofhVqPkoo49y6S4pwpMSpg=";
     };
     meta.homepage = "https://github.com/folke/trouble.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -26545,11 +26545,11 @@ final: prev: {
 
   zig-vim = buildVimPlugin {
     pname = "zig.vim";
-    version = "0-unstable-2026-11-08";
+    version = "0-unstable-2026-12-08";
     src = fetchgit {
       url = "https://codeberg.org/ziglang/zig.vim/";
-      rev = "73c2ffe85081993017efcee4d22d623eb0a6bc32";
-      hash = "sha256-Cwe5bD25EKFztgphcvvCsGYfD6OEpM8NXLL/YQl+KhM=";
+      rev = "9bebff807feeb8a8ec241c011d7870f02be77ae2";
+      hash = "sha256-njKUmhiwa1gJPA0caeDEFZhhPyR45nYOEU7gm0p1KHc=";
     };
     meta.homepage = "https://codeberg.org/ziglang/zig.vim/";
     meta.license = unfree;
