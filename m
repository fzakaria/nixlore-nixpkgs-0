From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] vimPlugins: update on 2026-11-09
Date: Tue, 10 Nov 2026 21:58:36 +0000
Message-ID: <586430.patch.64375c67e74a@nixpkgs.nixlore.dev>
In-Reply-To: <586430@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430/commits/64375c67e74a8f8b1849f6170ccab6b88fd56def
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 396 +++++++++---------
 .../editors/vim/plugins/overrides.nix         |   1 +
 2 files changed, 199 insertions(+), 198 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d86841f9686e..c464b30e099b 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-10-21";
+    version = "0-unstable-2026-11-06";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "98c0d97389a1d46d7ee442161e05e4175d3763ec";
-      hash = "sha256-KXMpFhJMp2Lsew5S2tQSBXJ3mKLbQXgaufdh4CZJv6w=";
+      rev = "d3e2250efab001fba40d2226361c0060ccf18fd6";
+      hash = "sha256-GYNnb+h8zjOjYhX7rZKlxGBgFZd8qzRBEaNkZPPSSqk=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -1135,12 +1135,12 @@ final: prev: {
 
   async-nvim = buildVimPlugin {
     pname = "async.nvim";
-    version = "0-unstable-2026-10-23";
+    version = "0-unstable-2026-11-03";
     src = fetchFromGitHub {
       owner = "lewis6991";
       repo = "async.nvim";
-      rev = "4182ab361c09ff251ac159c4a4110ec8e7723215";
-      hash = "sha256-QDjB4ONma0JFeQQZwmJyxRKHkFhEg9WvOnlniKFj6ng=";
+      rev = "028d843a892b4920d8306216369aeee9fbcebae5";
+      hash = "sha256-LAPrHEQ/AIA65aTmN9qIXcp5xmv+EaZSw3eZi6xRzfE=";
     };
     meta.homepage = "https://github.com/lewis6991/async.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -1639,12 +1639,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "0-unstable-2026-10-04";
+    version = "0-unstable-2026-11-03";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "7183774e90841f4bd27a47cb6e75cf532fd1192d";
-      hash = "sha256-NudlbRyiQxr50dzAAOyG7yybpVvnzhrXZUMBuAG/dBY=";
+      rev = "bd9ad214eaeefec5f937cb49effc3c0ffb2f57ac";
+      hash = "sha256-NmHpdi8r5eVl3NFVENLRuu0Xfee3SbE2yRtqBsgZB7U=";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -1667,12 +1667,12 @@ final: prev: {
 
   base46 = buildVimPlugin {
     pname = "base46";
-    version = "0-unstable-2026-10-18";
+    version = "0-unstable-2026-10-24";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "base46";
-      rev = "19023074b28ef5554909d27d934353603df256f0";
-      hash = "sha256-1hWdr4UNnRo4Jfi5tPjJEQE8Ft6WFOxMeoHTHhTnvac=";
+      rev = "d870ec89a7b2f28c4accce515f97b7bcc5b9d200";
+      hash = "sha256-mpOjOSGgatuVsoUg4nXVMsZ8cP4YqU5UmuxBsb9k+rE=";
     };
     meta.homepage = "https://github.com/nvchad/base46/";
     meta.license = unfree;
@@ -2535,12 +2535,12 @@ final: prev: {
 
   citruszest-nvim = buildVimPlugin {
     pname = "citruszest.nvim";
-    version = "0-unstable-2026-04-16";
+    version = "0-unstable-2026-11-06";
     src = fetchFromGitHub {
       owner = "zootedb0t";
       repo = "citruszest.nvim";
-      rev = "e6fed9ec3d0ac190b1387379c138ba5e23a1f4f9";
-      hash = "sha256-3MEAVKAblGysBhlrCf8j7Pf79tmylkjTnQkg6cvKMjg=";
+      rev = "c8c0017d1b2efa4b891af28995bae8d58c87528a";
+      hash = "sha256-9zhIekdVAcNa7Sm5Qk5w4fRTjU9LSr4DOyPfHoJ7Fuo=";
     };
     meta.homepage = "https://github.com/zootedb0t/citruszest.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -2702,12 +2702,12 @@ final: prev: {
 
   cmake-tools-nvim = buildVimPlugin {
     pname = "cmake-tools.nvim";
-    version = "0-unstable-2026-10-19";
+    version = "0-unstable-2026-10-27";
     src = fetchFromGitHub {
       owner = "Civitasv";
       repo = "cmake-tools.nvim";
-      rev = "83c098a015f9db5e83c8ef3dba1c2a5d43238695";
-      hash = "sha256-Hq3ceQBEKHveNrSlkuYHDPzBPHfRZcaIXvhQPxk4N3g=";
+      rev = "782a254c62a61af1d4febddd0d6dbc5ea414a027";
+      hash = "sha256-CYDvLIdRefRbK67NuX0YdKRYcffZ24ZEncP/7LZwnJk=";
     };
     meta.homepage = "https://github.com/Civitasv/cmake-tools.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -3023,12 +3023,12 @@ final: prev: {
 
   cmp-git = buildVimPlugin {
     pname = "cmp-git";
-    version = "0-unstable-2026-10-23";
+    version = "0-unstable-2026-11-09";
     src = fetchFromGitHub {
       owner = "petertriho";
       repo = "cmp-git";
-      rev = "fe2c6e5c2df760c7ba1b3e2332c090c7f6ba8ee7";
-      hash = "sha256-N6WU0pYAHNpKWrWkioI379O4c/V0wUeRQyoqZjx25DY=";
+      rev = "3560afaa037ccca9fb7c5806c198e9525498c9bc";
+      hash = "sha256-00bsBKeqkrJ/HGIyrcPbpDNP6vRpASwzn1RJfL3BQpo=";
     };
     meta.homepage = "https://github.com/petertriho/cmp-git/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3121,12 +3121,12 @@ final: prev: {
 
   cmp-nvim-lsp = buildVimPlugin {
     pname = "cmp-nvim-lsp";
-    version = "0-unstable-2025-11-13";
+    version = "0-unstable-2026-11-05";
     src = fetchFromGitHub {
       owner = "hrsh7th";
       repo = "cmp-nvim-lsp";
-      rev = "cbc7b02bb99fae35cb42f514762b89b5126651ef";
-      hash = "sha256-CYZdfAsJYQyW413fRvNbsS5uayuc6fKDvDLZ2Y7j3ZQ=";
+      rev = "cd4ee08a988deb47ac3726f418fb27fe1a95729d";
+      hash = "sha256-DuDwTirSMQ92H0Ge6+eMbg3hpgcCyyj5tgTo3mZ4gMQ=";
     };
     meta.homepage = "https://github.com/hrsh7th/cmp-nvim-lsp/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-10-21";
+    version = "0.0.82-unstable-2026-11-05";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "389b2c85584679bb46fe73f7ad7798c8eb6aabf3";
-      hash = "sha256-cHm4mjMxmw+IbnhlwQZrXEItgQfXlqylTy5lAAwk+tY=";
+      rev = "9cf0faed878376d4b43e437bb42ff2a5ef532372";
+      hash = "sha256-5CEONi4vsNjbfOZTWml4y//xH3+bRWUNaPlbA+uOMCU=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -3793,12 +3793,12 @@ final: prev: {
 
   colorful-winsep-nvim = buildVimPlugin {
     pname = "colorful-winsep.nvim";
-    version = "0-unstable-2026-04-26";
+    version = "0-unstable-2026-11-07";
     src = fetchFromGitHub {
       owner = "nvim-zh";
       repo = "colorful-winsep.nvim";
-      rev = "6134b5cd4a38990c7b720adc90973ed32f726179";
-      hash = "sha256-11F/cax2qRDQtxbmM8TfHlmko5gxX5VrW8lPcPFfIzU=";
+      rev = "7a8664fb8e91bd3435b3128c18dc814b3ddb11f5";
+      hash = "sha256-Pq0H0AbkVg8yvUDPYs0do7g/K6Ne51UWjQ58HYMbZqI=";
     };
     meta.homepage = "https://github.com/nvim-zh/colorful-winsep.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4270,12 +4270,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-10-19";
+    version = "0-unstable-2026-10-30";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "765da9f5faa5202956c6330d278d9101c58d87f3";
-      hash = "sha256-meDuImXeEcPOoC/X+5tesJ46N/hoK/3nL3IdrsZq0b4=";
+      rev = "21df2fcdf4517a60343c42982171ca7400df1fad";
+      hash = "sha256-OPGYzmtr7ZxJJ0mcigplcvV2b+nV+xJ7eAzpMpgK+GM=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -4704,12 +4704,12 @@ final: prev: {
 
   ddc-source-file = buildVimPlugin {
     pname = "ddc-source-file";
-    version = "0-unstable-2026-06-19";
+    version = "0-unstable-2026-10-31";
     src = fetchFromGitHub {
       owner = "LumaKernel";
       repo = "ddc-source-file";
-      rev = "8548b553c7dbf49728788c29142108c437e0ec76";
-      hash = "sha256-96W64aTUbyKgrEDaA6iFDcsVCA6TF3ei/xYyon/N2uY=";
+      rev = "0da1d6168670fd0105c4cb6fc5561554930503f2";
+      hash = "sha256-i2xONLkWO98hMVrmntPFezUvVMWsZAYyolIL8bEgBbQ=";
     };
     meta.homepage = "https://github.com/LumaKernel/ddc-source-file/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4718,12 +4718,12 @@ final: prev: {
 
   ddc-source-lsp = buildVimPlugin {
     pname = "ddc-source-lsp";
-    version = "1.2.0-unstable-2026-08-11";
+    version = "1.2.0-unstable-2026-10-31";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "ddc-source-lsp";
-      rev = "f25867c80c4ebab19ce4d9d32d85aabd646c8d56";
-      hash = "sha256-a8qc4CR0ZMstGVw+CfF/t0n+CSIJmsg8wII6CaZt4p8=";
+      rev = "a58e947ba780cf6a46dc353c3bea41e15dfc8777";
+      hash = "sha256-Hr3srWmgwT8uQVwi0pAv9qFiQ0FGaZh0cS3xgpfoW3k=";
     };
     meta.homepage = "https://github.com/Shougo/ddc-source-lsp/";
     meta.license = unfree;
@@ -5490,12 +5490,12 @@ final: prev: {
 
   dracula-vim = buildVimPlugin {
     pname = "dracula-vim";
-    version = "2.0.0-unstable-2026-10-23";
+    version = "2.0.0-unstable-2026-10-30";
     src = fetchFromGitHub {
       owner = "dracula";
       repo = "vim";
-      rev = "2cf60539da5bea64be8adf8a73a103e6e5f7f12c";
-      hash = "sha256-66wuy5ON629ekCDzCsMNoTLL2CN0EtcEdqlSO/PfYYQ=";
+      rev = "c689958744a93851b870e17ede7e9cbd28bc7cf8";
+      hash = "sha256-3nGBw9Q1AHfLD8aYnKQOkoHkBZ6EQz0IXl6E/POF2X0=";
     };
     meta.homepage = "https://github.com/dracula/vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5560,12 +5560,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-10-22";
+    version = "0-unstable-2026-11-08";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "e698b942a0a91cd5b457b828d16a66b7cb94d732";
-      hash = "sha256-2olw2ugDty1w7tJY8dgl7frs+d+elsuhGZ98OgdrGsw=";
+      rev = "9b4a5563f688729ccc0001028104e345594c76b3";
+      hash = "sha256-BMMRbCt9hRnOX1DGW0nwMzMDiBpfo5XicRJ1wPrskiA=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6009,12 +6009,12 @@ final: prev: {
 
   fcitx-nvim = buildVimPlugin {
     pname = "fcitx.nvim";
-    version = "0-unstable-2026-08-28";
+    version = "0-unstable-2026-10-31";
     src = fetchFromGitHub {
       owner = "h-hg";
       repo = "fcitx.nvim";
-      rev = "72cf374c6011a7f2e0bc5f896adba4e62700e41c";
-      hash = "sha256-nv38gSq6X7Q0aPdAknGjwfh8Bn+AxTpgUYK9kNyKfM8=";
+      rev = "97687d0da0087333a8a99896bb645488cfb057d3";
+      hash = "sha256-jEKyK528MHhzXk0qF0eiICTwKyaBDARYBdiJQ3cJGlo=";
     };
     meta.homepage = "https://github.com/h-hg/fcitx.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6431,12 +6431,12 @@ final: prev: {
 
   friendly-snippets = buildVimPlugin {
     pname = "friendly-snippets";
-    version = "0-unstable-2026-09-11";
+    version = "0-unstable-2026-11-08";
     src = fetchFromGitHub {
       owner = "rafamadriz";
       repo = "friendly-snippets";
-      rev = "b4d01b0fdf3c9a549961c2f9ffe8dc09be166219";
-      hash = "sha256-Wp10iRKSn6yNUmNbu2o10cKPkytNjs0cdjBUpEYVlow=";
+      rev = "7a1c9f7897a4eb078b157a04c7af81e5869215b1";
+      hash = "sha256-9MFq/F4T6EzEcPtUHGUmMeqQU/wXjTvGZfMgpCCkRyA=";
     };
     meta.homepage = "https://github.com/rafamadriz/friendly-snippets/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -6879,11 +6879,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-10-14";
+    version = "1.1.0-unstable-2026-11-04";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "a867a65a65d9d236164ed009fb534813d2e2c60b";
-      hash = "sha256-gv3sQkHA5J07J2qfuB6Hw/9LdC+vG9r58j4UT5t2U1s=";
+      rev = "14aa6edec963fa0087c22db942593403ea98db5c";
+      hash = "sha256-uKmC8KI6HI//jOMJxomYW8gmHOIPDOJOdRp8tvxVD9k=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -7213,12 +7213,12 @@ final: prev: {
 
   gruvbox-nvim = buildVimPlugin {
     pname = "gruvbox.nvim";
-    version = "2.0.0-unstable-2026-04-15";
+    version = "2.0.0-unstable-2026-11-04";
     src = fetchFromGitHub {
       owner = "ellisonleao";
       repo = "gruvbox.nvim";
-      rev = "154eb5ff5b96d0641307113fa385eaf0d36d9796";
-      hash = "sha256-SogU3DStdWDN6qRjOnbGzoZ9Vc+fqnNYZF7XEqFeMUw=";
+      rev = "48262cda6a8a921b159c8ec3e21b48ccd870b7b2";
+      hash = "sha256-fCZ5+1LKxLZ6s7YGcz/4r2uZNQ2KCfN/Da6ezv7iek8=";
     };
     meta.homepage = "https://github.com/ellisonleao/gruvbox.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -7368,11 +7368,11 @@ final: prev: {
 
   hare-vim = buildVimPlugin {
     pname = "hare.vim";
-    version = "0-unstable-2026-10-18";
+    version = "0-unstable-2026-11-06";
     src = fetchgit {
       url = "https://git.sr.ht/~sircmpwn/hare.vim";
-      rev = "c9b6beb14b14d8a7cb06c8e3d2e28fd3ebc516a3";
-      hash = "sha256-YlVQd7J04wCR1t0ToLCGqNmwBcT5dDrX1nQpzMKLv8o=";
+      rev = "4000c9918b1d2169b3ad78e440811c53f49ab639";
+      hash = "sha256-LliYxzXFb+UK2Tnct0FiOrkzPUOoibyKS35nQN+hEr0=";
     };
     meta.homepage = "https://git.sr.ht/~sircmpwn/hare.vim";
     meta.license = unfree;
@@ -9344,12 +9344,12 @@ final: prev: {
 
   llm-nvim = buildVimPlugin {
     pname = "llm.nvim";
-    version = "0-unstable-2026-09-23";
+    version = "0-unstable-2026-11-06";
     src = fetchFromGitHub {
       owner = "huggingface";
       repo = "llm.nvim";
-      rev = "fba54982924b701600f34dba0ce643de1514b698";
-      hash = "sha256-Pj64ZWjJnf1Y/ZfqrtowHRkJzSrjvSGIwt7Fpx4kWRE=";
+      rev = "4b359f9fa254e768aac9f860d740b6f6ca5b408c";
+      hash = "sha256-Cb4odxkZ6wtwWvA1muPnJjl/Gh0o18KTGseV3g8B7rc=";
     };
     meta.homepage = "https://github.com/huggingface/llm.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -9749,12 +9749,12 @@ final: prev: {
 
   markdown-nvim = buildVimPlugin {
     pname = "markdown.nvim";
-    version = "0-unstable-2025-12-22";
+    version = "0-unstable-2026-10-31";
     src = fetchFromGitHub {
       owner = "tadmccorkle";
       repo = "markdown.nvim";
-      rev = "093be911d90de03877f3009de36081c1a6242d51";
-      hash = "sha256-nmcMObcZW50GIV1Lz8Xd64OriwA87rO47EZ7TEyEcpw=";
+      rev = "4cb3e67fe8fc19a49fb3e90aa180b0ebba550a38";
+      hash = "sha256-5tF9pXQp6xjsAMl8HW2LRO+EzsRAmsnfmDskO4Iwhlw=";
     };
     meta.homepage = "https://github.com/tadmccorkle/markdown.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11318,12 +11318,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-10-23";
+    version = "1.4.0-unstable-2026-11-07";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "28091ba2e5dab64475a9f78f20554abdb8a08f61";
-      hash = "sha256-Hb/cPTYKCsM7OuFZwFqEtcuKCQWasqucbbma4hTSrPs=";
+      rev = "69b4caf88d5ae77b8cc21a599ec988ef725e8abd";
+      hash = "sha256-NNIIg2XwsHGUYngnXUZGXNnm4LExL0HjQ3SQ8aZJM30=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11402,12 +11402,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-10-21";
+    version = "3.0.0-unstable-2026-11-05";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "832a2db084ac25c2801fd73a3fab58f3c82ed2ec";
-      hash = "sha256-k3m7YISTuXPkO1USGb7RBbExBuRmcyx7d01QgToGOCU=";
+      rev = "ba2f33b64b996ff5530c4c45a3c432fb63aaa95b";
+      hash = "sha256-TOYewUYlNdfYSlq9I2fM2vbvA9MWPHveYZ5fKRKRKoA=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11767,12 +11767,12 @@ final: prev: {
 
   neotest-gtest = buildVimPlugin {
     pname = "neotest-gtest";
-    version = "0-unstable-2026-09-28";
+    version = "0-unstable-2026-10-25";
     src = fetchFromGitHub {
       owner = "alfaix";
       repo = "neotest-gtest";
-      rev = "bdffb45731ed2a6f40ca94ed662cadb8add73b30";
-      hash = "sha256-qQfNur/XKGI6yTSMdqaGZrO6LqWD41TXL2E2Y9zH3tc=";
+      rev = "9e8031a8751e0ecd7d673a7abc48671b66e3be85";
+      hash = "sha256-xWwt3g8edNPy8xYSZhR2x74JupLnWVw2Oe7+yOyMHPs=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/alfaix/neotest-gtest/";
@@ -12355,12 +12355,12 @@ final: prev: {
 
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
-    version = "0-unstable-2026-07-29";
+    version = "0-unstable-2026-11-02";
     src = fetchFromGitHub {
       owner = "tamago324";
       repo = "nlsp-settings.nvim";
-      rev = "d337022c9f8d4e81c4ce6a95b5736d68c2a20d20";
-      hash = "sha256-GCeabEf9kS8BtL653Ys6ad0VR1C87V35YqBogZZY/Tk=";
+      rev = "37efa8aad710cd2664108af27b48dee1b823daa6";
+      hash = "sha256-QkcO2FFsYhDXIcqBQk/loG3prA2YbOiCO/lq9A/V2og=";
     };
     meta.homepage = "https://github.com/tamago324/nlsp-settings.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12453,12 +12453,12 @@ final: prev: {
 
   none-ls-nvim = buildVimPlugin {
     pname = "none-ls.nvim";
-    version = "0-unstable-2026-08-10";
+    version = "0-unstable-2026-11-06";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "none-ls.nvim";
-      rev = "c4b82bb63b13856ba4d6b971b7aad3bb38fc6fe2";
-      hash = "sha256-z+iiRl0C0aaT/vm+apyr5PL91TbzBl+FVwgXY+hJz54=";
+      rev = "0b281893e36fe147077b49f022bf9cd78af3ad12";
+      hash = "sha256-5K72YseU+NWb2hzK7JZVrkRuZn9pmGKUJKGP+yWtrgE=";
     };
     meta.homepage = "https://github.com/nvimtools/none-ls.nvim/";
     meta.license = getLicenseFromSpdxId "Unlicense";
@@ -12565,12 +12565,12 @@ final: prev: {
 
   nvchad = buildVimPlugin {
     pname = "nvchad";
-    version = "2.5-unstable-2026-10-19";
+    version = "2.5-unstable-2026-10-24";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "nvchad";
-      rev = "262f103d3cbe22da7f352c9e01306cf5a34fd8a1";
-      hash = "sha256-HVnS+W4laBFrQV8w99FQx50V1l6NwE9XXuggq6JPo6U=";
+      rev = "87d6a41ec07ab995de912a892749b6b4805ad2b3";
+      hash = "sha256-QR4qmJLisyIr4I40vTXWfQQZhKrzwNxb0A+u2/GHDbk=";
     };
     meta.homepage = "https://github.com/nvchad/nvchad/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -12579,12 +12579,12 @@ final: prev: {
 
   nvchad-ui = buildVimPlugin {
     pname = "nvchad-ui";
-    version = "0-unstable-2026-10-18";
+    version = "0-unstable-2026-10-31";
     src = fetchFromGitHub {
       owner = "nvchad";
       repo = "ui";
-      rev = "78c96eee08ad8eb73e39f7aeff8d978be40b3f91";
-      hash = "sha256-YvvgTue7q2+nHLfrBsYXWFZWhcQ16z3OYGnZ8Oq0H9U=";
+      rev = "8cbf0dc1883b20a1df114149c187d250f0af0853";
+      hash = "sha256-nL3kAPBUyOqfjgXZ3kALTD5aevOtYZz7fUpdutR175k=";
     };
     meta.homepage = "https://github.com/nvchad/ui/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -13038,12 +13038,12 @@ final: prev: {
 
   nvim-docs-view = buildVimPlugin {
     pname = "nvim-docs-view";
-    version = "0-unstable-2026-06-11";
+    version = "0-unstable-2026-10-28";
     src = fetchFromGitHub {
       owner = "amrbashir";
       repo = "nvim-docs-view";
-      rev = "a1696d058a4223d8c3615bb305abfa638c5689a9";
-      hash = "sha256-Ws/s3tgFTZczTVDjagBSY2bfso7oWRFB4oy/Y3DFdEA=";
+      rev = "98f345b3827e959b178d8768d52c8c377d3aafbf";
+      hash = "sha256-U062PHEc72/8rqqJDSDfawEhv82Pqm2eq4D81HT7gI8=";
     };
     meta.homepage = "https://github.com/amrbashir/nvim-docs-view/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -13428,11 +13428,11 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "05-unstable-2026-10-07";
+    version = "05-unstable-2026-10-29";
     src = fetchgit {
       url = "https://codeberg.org/mfussenegger/nvim-lint/";
-      rev = "f6230a5c06ba59e6059c14637f1dbe29a7978b9b";
-      hash = "sha256-0efsCxMeYu1Wp/lhWFV1MWTRsa9aW25YQIU1rccezBM=";
+      rev = "52107ce2076a27a285af781248e2c59bad817cd0";
+      hash = "sha256-Q/UqA4DQ242FXcUYYAB7RWQ6RdUkDC57M97k3SWx2Gw=";
     };
     meta.homepage = "https://codeberg.org/mfussenegger/nvim-lint/";
     meta.license = unfree;
@@ -13847,12 +13847,12 @@ final: prev: {
 
   nvim-scrollview = buildVimPlugin {
     pname = "nvim-scrollview";
-    version = "6.3.0-unstable-2026-08-10";
+    version = "6.3.0-unstable-2026-10-26";
     src = fetchFromGitHub {
       owner = "dstein64";
       repo = "nvim-scrollview";
-      rev = "b9e6ee00e9e20330b426fbec47812c2213d371ca";
-      hash = "sha256-ijWyhj18Yu2kvEwrpQ2AYvaQClHwXyqjHqxC1FwKQaM=";
+      rev = "ce007c654e6af5f9dc5a8c92ea300e623fface1a";
+      hash = "sha256-n/ySqwnE7AgYHGpFvVQJQ62inYKZ4SkA58UQu/vrZfE=";
     };
     meta.homepage = "https://github.com/dstein64/nvim-scrollview/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14085,12 +14085,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-10-19";
+    version = "0.10.0-unstable-2026-11-07";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "29212d826054bb2948fa9d3a99eca9bf6a050eb2";
-      hash = "sha256-AVEAmYYl94+Llyp63Sq1VRRJDruNBVmJRmKCIU9vorw=";
+      rev = "19bdfc04f40ed2ccb3340591d125f759b0406875";
+      hash = "sha256-EuLuGBCFN7enVAP8PCSefWv6rYx3673hb59PIA9oAn8=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14477,12 +14477,12 @@ final: prev: {
 
   nvzone-volt = buildVimPlugin {
     pname = "nvzone-volt";
-    version = "0-unstable-2025-09-13";
+    version = "0-unstable-2026-10-26";
     src = fetchFromGitHub {
       owner = "nvzone";
       repo = "volt";
-      rev = "620de1321f275ec9d80028c68d1b88b409c0c8b1";
-      hash = "sha256-5Xao1+QXZOvqwCXL6zWpckJPO1LDb8I7wtikMRFQ3Jk=";
+      rev = "4351c5cd790a0d39491c4d5c75dd62d7db3d3414";
+      hash = "sha256-WJWI8qwg3HN8QgOUsSyfoJYamf9dF0JvtcZhlA9c7ec=";
     };
     meta.homepage = "https://github.com/nvzone/volt/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -14547,12 +14547,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "0-unstable-2026-10-13";
+    version = "0-unstable-2026-11-06";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "8461d99d13cca243f89848bf4d9fadee096f0a48";
-      hash = "sha256-HZOX3QIZ6XZVuiSnr9rbdmd7yNk+uDznC98GcEb9qBE=";
+      rev = "419e67aee457406423e7cb4fc41d721ecda61bcd";
+      hash = "sha256-1JgzBSL5UdnE5fdMkMc0vGxi19q3Ogj9h/GjFyWQNYM=";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14897,12 +14897,12 @@ final: prev: {
 
   outline-nvim = buildVimPlugin {
     pname = "outline.nvim";
-    version = "1.2.0-unstable-2026-10-10";
+    version = "1.2.0-unstable-2026-10-26";
     src = fetchFromGitHub {
       owner = "hedyhli";
       repo = "outline.nvim";
-      rev = "d8e48fe265fa9c33364809bf9cf32a1f032a8ac1";
-      hash = "sha256-BKK5VR9QV53DD47zRNZCUQLJvWguVp3KszpDzYowfEU=";
+      rev = "03ce1482222dc2bf1f781559508301f05382936d";
+      hash = "sha256-s17RigLhBQlg8Gk6DSxK/VUxo4Dvs1LIfnh4Q8DJmZc=";
     };
     meta.homepage = "https://github.com/hedyhli/outline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15318,12 +15318,12 @@ final: prev: {
 
   plantuml-syntax = buildVimPlugin {
     pname = "plantuml-syntax";
-    version = "0.2.0-unstable-2024-08-25";
+    version = "0.2.0-unstable-2026-10-28";
     src = fetchFromGitHub {
       owner = "aklt";
       repo = "plantuml-syntax";
-      rev = "9d4900aa16674bf5bb8296a72b975317d573b547";
-      hash = "sha256-qmo5xI7Vugtsbl95RW2Pnu6cDei1Xz7Pq06HrrwPpI4=";
+      rev = "c14231d4f86645d9e8b291eae18bee5a7bc4a0fa";
+      hash = "sha256-xGBqD0fitJZvfyOgDQh8PpUTD3k1gkpu4dIyNeuMT44=";
     };
     meta.homepage = "https://github.com/aklt/plantuml-syntax/";
     meta.license = getLicenseFromSpdxId "Vim";
@@ -15571,12 +15571,12 @@ final: prev: {
 
   pum-vim = buildVimPlugin {
     pname = "pum.vim";
-    version = "2.0-unstable-2026-10-23";
+    version = "2.0-unstable-2026-10-30";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "pum.vim";
-      rev = "ad96cdd07ccd78fbbe27607630f0c1cf70b3a9c0";
-      hash = "sha256-VhkMUIc644av+zTz6YFGTZPECmO8SREazxOjWgf+Byc=";
+      rev = "5e8d57ca472e8b0cf08a1428233320dd1e1376a2";
+      hash = "sha256-h0gjT30TQv4oK7Eur/RY9gfUtWq4zj1eL/BfqFH9xK0=";
     };
     meta.homepage = "https://github.com/Shougo/pum.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15907,12 +15907,12 @@ final: prev: {
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "0-unstable-2026-09-23";
+    version = "0-unstable-2026-10-29";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "684b3484796ea44595bebbfddee4fa4dbfc90939";
-      hash = "sha256-AYYzm0JwklBxZNO+pNdKOcPvWQa4y24SIlblzAlGs9E=";
+      rev = "ea18f97c58276e213736c9f0193f7aa4c690693e";
+      hash = "sha256-+9ipMoZ34l8Zdk8NDteeNVuD610pfcKvZYZpO5egnV8=";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16132,12 +16132,12 @@ final: prev: {
 
   roslyn-nvim = buildVimPlugin {
     pname = "roslyn.nvim";
-    version = "0-unstable-2026-09-10";
+    version = "0-unstable-2026-11-01";
     src = fetchFromGitHub {
       owner = "seblyng";
       repo = "roslyn.nvim";
-      rev = "bf1bd4e70bc7068d1b4aebf4ce03cc19a86615be";
-      hash = "sha256-YycY9uzShSxnKKJZxPLjOKPiwGfodOnHvrrFhqemcVI=";
+      rev = "13103877cd3adcc395e80740fa5de104457eb22b";
+      hash = "sha256-sQlahgL0WrkYbv7Xsa9cHu/KhIKy121zbakd3uZ3Ok4=";
     };
     meta.homepage = "https://github.com/seblyng/roslyn.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16201,12 +16201,12 @@ final: prev: {
 
   rust-vim = buildVimPlugin {
     pname = "rust.vim";
-    version = "0-unstable-2022-11-27";
+    version = "0-unstable-2026-10-27";
     src = fetchFromGitHub {
       owner = "rust-lang";
       repo = "rust.vim";
-      rev = "889b9a7515db477f4cb6808bef1769e53493c578";
-      hash = "sha256-70kp644jOtJ4wguty/SUFX+YEsoxW12LGg3vZh7BdPY=";
+      rev = "2beee60144703b574fd95adaa07e0dfd83e71006";
+      hash = "sha256-lgMUJItzR55Ij4Mdcr3UuB5g/4lo0ZCLvcUS1KHaP1U=";
     };
     meta.homepage = "https://github.com/rust-lang/rust.vim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -16271,12 +16271,12 @@ final: prev: {
 
   satellite-nvim = buildVimPlugin {
     pname = "satellite.nvim";
-    version = "1.0.0-unstable-2026-05-01";
+    version = "1.0.0-unstable-2026-11-09";
     src = fetchFromGitHub {
       owner = "lewis6991";
       repo = "satellite.nvim";
-      rev = "87843c9c8f28b54332497302de380a6d94c9e82b";
-      hash = "sha256-2kvs9HgNcLy7ym2C2XZRv3Qa2ttNLdpa9l7oRYy8KLQ=";
+      rev = "fc48d8b7644a9636922690287568ef998eacad93";
+      hash = "sha256-FKypxSXbZOQmbMk8DV9+wYjYE+sdjeQHenvTSrGy0eE=";
     };
     meta.homepage = "https://github.com/lewis6991/satellite.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16313,12 +16313,12 @@ final: prev: {
 
   scope-nvim = buildVimPlugin {
     pname = "scope.nvim";
-    version = "0-unstable-2026-10-12";
+    version = "0-unstable-2026-11-08";
     src = fetchFromGitHub {
       owner = "tiagovla";
       repo = "scope.nvim";
-      rev = "01cc3d5bb794e6d7afbb1b02a7e941ddf736d9ea";
-      hash = "sha256-G1pwncIeE4nvZmGBzNkDmy9ZrBma7MCMD+vFc+ua2O4=";
+      rev = "d7b7e315975dee119248b818ed6785180b27c1f0";
+      hash = "sha256-J6dBDzZvZDMbnRZGX7QJDWZXd4odixw6MLn8mE/VePI=";
     };
     meta.homepage = "https://github.com/tiagovla/scope.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -17829,12 +17829,12 @@ final: prev: {
 
   telescope-hierarchy-nvim = buildVimPlugin {
     pname = "telescope-hierarchy.nvim";
-    version = "0-unstable-2026-10-02";
+    version = "0-unstable-2026-10-27";
     src = fetchFromGitHub {
       owner = "jmacadie";
       repo = "telescope-hierarchy.nvim";
-      rev = "c8a349d8c15f22edef29b061809341f5dea37de5";
-      hash = "sha256-5PTXZhLIjQEAM6/u1npVYIVnEQawmTuESR7rF66/uWk=";
+      rev = "ae78f7a7f2d2aa6fc511efca60a63c491c6ae926";
+      hash = "sha256-OcJwoX8CxbD0fUO+CtGH/DwjRNInwsk3cn+93/XplA0=";
     };
     meta.homepage = "https://github.com/jmacadie/telescope-hierarchy.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18320,12 +18320,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "1.0.0-unstable-2026-10-04";
+    version = "1.0.0-unstable-2026-11-03";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "36e3c153f3f1c97909a922a1af7c95876d1f42d8";
-      hash = "sha256-drMlxqKzbp/lhrqU4vywJkjSbK6EzHK+c3DLuKO51+k=";
+      rev = "e6e371cc583ef33436743052283c152e778b34bb";
+      hash = "sha256-3paX7fl0O530IK1JfDRk8eW8O4GGuN/6hhze9xDJRjw=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18334,12 +18334,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "01-unstable-2026-10-03";
+    version = "01-unstable-2026-11-03";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "20b38956ff17a7f72ee51b01fbc2638a376d063d";
-      hash = "sha256-0H8Fg+gAfpmPrZFadlOh/mh+yZkHz6zvt2v9nxVttC0=";
+      rev = "cd11247c404739be0c4a77042e862c3a3967eb26";
+      hash = "sha256-rW667FCYbNphWZSuYfmnTm4tZzzcWylRCZtNImtPtm8=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.license = unfree;
@@ -18348,12 +18348,12 @@ final: prev: {
 
   tiny-cmdline-nvim = buildVimPlugin {
     pname = "tiny-cmdline.nvim";
-    version = "0-unstable-2026-09-13";
+    version = "0-unstable-2026-10-25";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-cmdline.nvim";
-      rev = "d83700b48d8ff5625dbef4029af071db559544e5";
-      hash = "sha256-3Qyo1a8H6JboAWJ5t0r5jFIY/UMCvgVQb/8fL1KXLN4=";
+      rev = "ac9c6557c66da6308eb523643df8778f3cbe652f";
+      hash = "sha256-tqbpwW1zgGDpvNnrI0JqD1Suis/UU/tSw60sv01Q8Uc=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-cmdline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18460,12 +18460,12 @@ final: prev: {
 
   tmux-nvim = buildVimPlugin {
     pname = "tmux.nvim";
-    version = "0-unstable-2026-10-16";
+    version = "0-unstable-2026-10-24";
     src = fetchFromGitHub {
       owner = "aserowy";
       repo = "tmux.nvim";
-      rev = "c597dd163e6c0cc013e53c92f02218e1858dd27d";
-      hash = "sha256-Nec4gr6qQYzp1jcdZhdRHKKghRV2RAM7MOzE3MVPQoE=";
+      rev = "5971292e1322c1ae1c305bd6df58e6d1bf7527bb";
+      hash = "sha256-jXnVB1cd0QjcUHA61c8DFSll1sIaYFLRDAHONa9L9EE=";
     };
     meta.homepage = "https://github.com/aserowy/tmux.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18545,12 +18545,12 @@ final: prev: {
 
   tokyodark-nvim = buildVimPlugin {
     pname = "tokyodark.nvim";
-    version = "0-unstable-2025-11-13";
+    version = "0-unstable-2026-11-05";
     src = fetchFromGitHub {
       owner = "tiagovla";
       repo = "tokyodark.nvim";
-      rev = "659aff3c73dc2e0159314050a81671f0b2eaad01";
-      hash = "sha256-THvvevUwK3p/aZW+FI2RNnduqWBcmWF5tueYwEY43FI=";
+      rev = "d641d15fd1007649d1a9b35876ae05a2e1bde1df";
+      hash = "sha256-zScCBgNt1rWC+kT9MzbwGrOmTYLN74I+vOUgF9zTVrE=";
     };
     meta.homepage = "https://github.com/tiagovla/tokyodark.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -18658,12 +18658,12 @@ final: prev: {
 
   treewalker-nvim = buildVimPlugin {
     pname = "treewalker.nvim";
-    version = "0-unstable-2026-08-31";
+    version = "0-unstable-2026-11-05";
     src = fetchFromGitHub {
       owner = "aaronik";
       repo = "treewalker.nvim";
-      rev = "976eb9921c2f26a9a4314b5a0f4842d447a49592";
-      hash = "sha256-bAaIOCGKunOTu95xxu+ZLJ66U/VDQZSKKYqx67Iux4o=";
+      rev = "9478b86c315d90a24154465c3fa8c6a3596f9d42";
+      hash = "sha256-pb1A2rvawNExpxdIzpE1Vd2mYB1VEalS2pPtIUSkYzI=";
     };
     meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19262,12 +19262,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2026-10-17";
+    version = "0.14-unstable-2026-11-03";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "04628e741dbbf4361abf55c5dbe856f23e126ddb";
-      hash = "sha256-j+0fBMNcOclhuhC1FGM1/0l5OnT99OyAhyI7WxWRGck=";
+      rev = "4e1b4d37d59e4da563544b35878a1d02b7298218";
+      hash = "sha256-VQtOxMTzS0bZ5alVauGz9uRfo2p8p1qpOAOdtxCuMZg=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.license = unfree;
@@ -20662,12 +20662,12 @@ final: prev: {
 
   vim-dadbod-completion = buildVimPlugin {
     pname = "vim-dadbod-completion";
-    version = "0-unstable-2025-03-19";
+    version = "0-unstable-2026-10-24";
     src = fetchFromGitHub {
       owner = "kristijanhusak";
       repo = "vim-dadbod-completion";
-      rev = "a8dac0b3cf6132c80dc9b18bef36d4cf7a9e1fe6";
-      hash = "sha256-F+bCrgrRyNtgafwMSjkEBVj3LCBlxFZKajMF0K+x8D8=";
+      rev = "8c65c6b02e8434e5360fc78097e489c05e899697";
+      hash = "sha256-uhDd3vpU2NgNjJd3WGW/Ka34qjKDt9CZKmmqMN5lYuE=";
     };
     meta.homepage = "https://github.com/kristijanhusak/vim-dadbod-completion/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -21614,11 +21614,11 @@ final: prev: {
 
   vim-graphql = buildVimPlugin {
     pname = "vim-graphql";
-    version = "1.6-unstable-2026-08-23";
+    version = "1.6-unstable-2026-11-04";
     src = fetchFromGitHub {
       owner = "jparise";
       repo = "vim-graphql";
-      rev = "ebea1e6bc93e85aa71848112b8a42f95468ac566";
+      rev = "089869ea082c05b74fdc945fc726aa7eddd205a0";
       hash = "sha256-hN+YE6PQnApdK5dKERJBVpKepicYIgsfY5mpZiiOcfE=";
     };
     meta.homepage = "https://github.com/jparise/vim-graphql/";
@@ -21684,12 +21684,12 @@ final: prev: {
 
   vim-habamax = buildVimPlugin {
     pname = "vim-habamax";
-    version = "0-unstable-2026-10-02";
+    version = "0-unstable-2026-11-07";
     src = fetchFromGitHub {
       owner = "habamax";
       repo = "vim-habamax";
-      rev = "b5c4fbcc61aff50e132d0dfb83940a9f1a6f6303";
-      hash = "sha256-ZjkqzYqwwlVvhzyECc7XZD4q+TOfE5n4CiHwFr/Eulg=";
+      rev = "43964daec96cbedcd3e45023093d27496d8114f2";
+      hash = "sha256-nbFLMQPFq/ZtP9ypa6uMulF+mYETWwsQWF2uyRP+K+Q=";
     };
     meta.homepage = "https://github.com/habamax/vim-habamax/";
     meta.license = unfree;
@@ -22105,12 +22105,12 @@ final: prev: {
 
   vim-jack-in = buildVimPlugin {
     pname = "vim-jack-in";
-    version = "0-unstable-2026-10-20";
+    version = "0-unstable-2026-10-28";
     src = fetchFromGitHub {
       owner = "clojure-vim";
       repo = "vim-jack-in";
-      rev = "6fa90601f22d830e3c27883da045090674a1b855";
-      hash = "sha256-yzw3oN0h8xgsiAzgQAQQVtBbJKhfzBUMiNvteUKYx0w=";
+      rev = "206f00a67768f285a3364945b54087478ada58a5";
+      hash = "sha256-ggaLyn4bwG/IbgUTElUbjbdfCH+kt2FtzbW3NpNT5aU=";
     };
     meta.homepage = "https://github.com/clojure-vim/vim-jack-in/";
     meta.license = unfree;
@@ -22666,12 +22666,12 @@ final: prev: {
 
   vim-lsp-settings = buildVimPlugin {
     pname = "vim-lsp-settings";
-    version = "0.0.1-unstable-2026-10-16";
+    version = "0.0.1-unstable-2026-11-05";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "vim-lsp-settings";
-      rev = "83f6480823d7c2fdd0e2b38cbd50fe8d39f4741f";
-      hash = "sha256-qyrpMJo7bqrtUcfm9W5yYD93vCrvF1Z5/SO0WiirhfY=";
+      rev = "b3afe6c01f09215a7b0856ab370fbbabd03f900b";
+      hash = "sha256-/NA7IV4glNcJi3/rC4R4VIE7BQpBJQhUlYgDaWngtas=";
     };
     meta.homepage = "https://github.com/mattn/vim-lsp-settings/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -23520,12 +23520,12 @@ final: prev: {
 
   vim-pets = buildVimPlugin {
     pname = "vim-pets";
-    version = "0-unstable-2026-09-21";
+    version = "0-unstable-2026-11-05";
     src = fetchFromGitHub {
       owner = "MeF0504";
       repo = "vim-pets";
-      rev = "270aaaae963390650658ac7cce7cfce32d09b6d2";
-      hash = "sha256-AE+j8gZx5P70qW26abyWvui5YhToTyc1iFHCz0L76eU=";
+      rev = "a7873595d9b509c243f67a527b188b7f7d84f989";
+      hash = "sha256-LyLCD5wqi8amSi/BJ6SGctYMwjR23Qqu1zZUOrx4po4=";
     };
     meta.homepage = "https://github.com/MeF0504/vim-pets/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24276,12 +24276,12 @@ final: prev: {
 
   vim-slime = buildVimPlugin {
     pname = "vim-slime";
-    version = "0-unstable-2026-08-16";
+    version = "0-unstable-2026-11-08";
     src = fetchFromGitHub {
       owner = "jpalardy";
       repo = "vim-slime";
-      rev = "305b4d81ff4630af5137fdeffb54aa0fef14761b";
-      hash = "sha256-zydekvwhStqywnMBMRGUE23i9Hu+5SCDEP8D6uhAAOs=";
+      rev = "375999b91aa9bd227350140d4aedc6d2ff8554ac";
+      hash = "sha256-Hysz5n9OafR58eK4MdPQf1x+nPi7a8Pe6vdwvWz28Ac=";
     };
     meta.homepage = "https://github.com/jpalardy/vim-slime/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24471,12 +24471,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2026-09-25";
+    version = "0.5.2-unstable-2026-10-29";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "8543d5adb87eb173ec2dee6bb1ad6dbb011741c4";
-      hash = "sha256-AExOpjZ+aoGl8RxR+2mlPKjLJtpyKH8MrL1KIviMD1s=";
+      rev = "42f88e79a465e9682783a09b816641c944775424";
+      hash = "sha256-JhsUn9uGYljbDUIqLCOKvcHgkZLqmBIHa7tLw+Wm54Y=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -24862,12 +24862,12 @@ final: prev: {
 
   vim-textobj-line = buildVimPlugin {
     pname = "vim-textobj-line";
-    version = "0.0.2-unstable-2021-09-27";
+    version = "0.0.2-unstable-2026-10-25";
     src = fetchFromGitHub {
       owner = "kana";
       repo = "vim-textobj-line";
-      rev = "1a6780d29adcf7e464e8ddbcd0be0a9df1a37339";
-      hash = "sha256-h7c6PMg4rJMH1f+NibOuQW/ComTmtCMpkCqntezwKTY=";
+      rev = "2ea468d38702bfb7f9cacc5cdd787bb406ba7aec";
+      hash = "sha256-istCRkN+Aw6dwLyId07Dy6ZMEunuaFL4MQgvov5pd5U=";
     };
     meta.homepage = "https://github.com/kana/vim-textobj-line/";
     meta.license = unfree;
@@ -25408,15 +25408,15 @@ final: prev: {
 
   vim-wordmotion = buildVimPlugin {
     pname = "vim-wordmotion";
-    version = "0-unstable-2023-02-26";
+    version = "0-unstable-2026-11-08";
     src = fetchFromGitHub {
       owner = "chaoren";
       repo = "vim-wordmotion";
-      rev = "81d9bd298376ab0dc465c85d55afa4cb8d5f47a1";
-      hash = "sha256-2rTYzg5arjZXim9T+WfDWb5CIA2iN7gIuthcvqifhMk=";
+      rev = "8e7f88d724f333b695d945139b3327d82d5d76be";
+      hash = "sha256-8vHivXWQTC9lF+CBPVpDnMQG4TZZqjsOn7PXX0Bb92U=";
     };
     meta.homepage = "https://github.com/chaoren/vim-wordmotion/";
-    meta.license = unfree;
+    meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
 
@@ -25660,12 +25660,12 @@ final: prev: {
 
   vimproc-vim = buildVimPlugin {
     pname = "vimproc.vim";
-    version = "10.0-unstable-2024-09-04";
+    version = "10.0-unstable-2026-10-31";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "vimproc.vim";
-      rev = "63a4ce0768c7af434ac53d37bdc1e7ff7fd2bece";
-      hash = "sha256-k4+fOMcIA6jxh10oSMR1VkNj9bN+On2ycsEgQoqD1Bs=";
+      rev = "480e04abe2c9359c055c82c78c42a961c087b858";
+      hash = "sha256-+jXCJnIXMEbWJOEN06IfiXKdwJO5CI+jBhs8uVv5UIc=";
     };
     meta.homepage = "https://github.com/Shougo/vimproc.vim/";
     meta.license = unfree;
@@ -26193,12 +26193,12 @@ final: prev: {
 
   wrapping-nvim = buildVimPlugin {
     pname = "wrapping.nvim";
-    version = "2.1.3-unstable-2026-05-11";
+    version = "2.1.3-unstable-2026-10-24";
     src = fetchFromGitHub {
       owner = "andrewferrier";
       repo = "wrapping.nvim";
-      rev = "3ecfb37cdc189a4e32d646e1c2ae0f46b9d62740";
-      hash = "sha256-IIAYVs6Yesd/dny9F4uOF01JyRznZxu/cOE0qEpK6B0=";
+      rev = "0e25723cef7cd49f4e267e33ba4afbb2e5b63fff";
+      hash = "sha256-MBleGxmsJAiOfoPWFrlymHuY1Z2mvaB2oNHx0kTFQ8c=";
     };
     meta.homepage = "https://github.com/andrewferrier/wrapping.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26361,12 +26361,12 @@ final: prev: {
 
   yanky-nvim = buildVimPlugin {
     pname = "yanky.nvim";
-    version = "2.0.0-unstable-2026-10-06";
+    version = "2.0.0-unstable-2026-11-03";
     src = fetchFromGitHub {
       owner = "gbprod";
       repo = "yanky.nvim";
-      rev = "adcabd8512bead30184916fa9277e73c021ef099";
-      hash = "sha256-gKyzf7r6ryG8YSEQuy0usvG0wc1Er5KGw9lUlCi0JkU=";
+      rev = "edcbe0f6d693b9e7860626094f886a2d79cfe63b";
+      hash = "sha256-rOWG6FRxIDw48IrprVku0x0HdIDdnNC/H1yfK9DDAPQ=";
     };
     meta.homepage = "https://github.com/gbprod/yanky.nvim/";
     meta.license = getLicenseFromSpdxId "WTFPL";
@@ -26503,12 +26503,12 @@ final: prev: {
 
   zen-nvim = buildVimPlugin {
     pname = "zen.nvim";
-    version = "0-unstable-2026-10-22";
+    version = "0-unstable-2026-11-01";
     src = fetchFromGitHub {
       owner = "sand4rt";
       repo = "zen.nvim";
-      rev = "e1f0b3be2d78ec9d4386aefc86f03f17c4c41b29";
-      hash = "sha256-y02+BsM+Q/j1W0c9yfKqJM0mX4g6FNpq/EihXB7S+r8=";
+      rev = "79580b921883867481fe35a77c56eb306e796aa2";
+      hash = "sha256-YU4D5Y098twfyC2dKrO3Zj70B4ZRriiGkCh9qaBOWlM=";
     };
     meta.homepage = "https://github.com/sand4rt/zen.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26559,11 +26559,11 @@ final: prev: {
 
   zig-vim = buildVimPlugin {
     pname = "zig.vim";
-    version = "0-unstable-2026-08-02";
+    version = "0-unstable-2026-11-08";
     src = fetchgit {
       url = "https://codeberg.org/ziglang/zig.vim/";
-      rev = "4842ab8cb1b000a9acb0a06170d404d12a154918";
-      hash = "sha256-NlAKYbw/4jnHlDLmUDzxhZS7vVFjHYdzydF/SDSdohA=";
+      rev = "73c2ffe85081993017efcee4d22d623eb0a6bc32";
+      hash = "sha256-Cwe5bD25EKFztgphcvvCsGYfD6OEpM8NXLL/YQl+KhM=";
     };
     meta.homepage = "https://codeberg.org/ziglang/zig.vim/";
     meta.license = unfree;
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 5af4641071fd..a1d46e7bb5ed 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3270,6 +3270,7 @@ assertNoAdditions {
       "nvchad.blink.config"
       # Circular dependency with base46
       "nvchad.utils"
+      "nvchad.themes.api"
     ];
   };
 
