From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins: update on 2025-12-12
Date: Fri, 12 Dec 2025 03:38:55 +0000
Message-ID: <470047.patch.d3f8fb44d19a@nixpkgs.nixlore.dev>
In-Reply-To: <470047@nixpkgs.nixlore.dev>
References: <470047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470047/commits/d3f8fb44d19a07bc2b2c6faddd9c3aeb1d647523
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 402 +++++++++---------
 1 file changed, 201 insertions(+), 201 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 1e585374ad84..6400c39a8e9c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -217,12 +217,12 @@ final: prev: {
 
   LeaderF = buildVimPlugin {
     pname = "LeaderF";
-    version = "2025-12-06";
+    version = "2025-12-12";
     src = fetchFromGitHub {
       owner = "Yggdroot";
       repo = "LeaderF";
-      rev = "d3b6a95642d14222666b47f6f916f3986bca5268";
-      sha256 = "0m60543xidcfc04axm7iksrv7w26rb53fiyja171civvvclp9nij";
+      rev = "f1d6e9a545c25945feaf373d4f284c268610aa14";
+      sha256 = "1j2f1ijddcrkg91v4ax68m29spy2vi0x7qkksmcyikphqg6sm8vb";
     };
     meta.homepage = "https://github.com/Yggdroot/LeaderF/";
     meta.hydraPlatforms = [ ];
@@ -412,12 +412,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "2025-12-05";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "21645280ad06fce01ef109e82d76302dcbe62756";
-      sha256 = "11w6rcvc0v64949825pksg89wm5jqha7w1rpn9x0j8r79cd0fdys";
+      rev = "a025c78b147affef1aabb8aa360c92be2e0377a0";
+      sha256 = "16gbk8h9nb9k7yhxmsrrd3zxm12480qlss3amirkiaxmic7nj7qy";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.hydraPlatforms = [ ];
@@ -660,12 +660,12 @@ final: prev: {
 
   advanced-git-search-nvim = buildVimPlugin {
     pname = "advanced-git-search.nvim";
-    version = "2025-10-31";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "aaronhallaert";
       repo = "advanced-git-search.nvim";
-      rev = "e6d0fa39c7b058b4f3019912c3e26f854c4e36af";
-      sha256 = "0knc41f4yzahzxqq112lgwism2jlm2sz58pian03lxkjgnvrylwb";
+      rev = "cead1214709226bdef89093f0c58964fb65c81e8";
+      sha256 = "0fgfxnj0cy4qhqgnmmpr8pk0vcrrvvipjmvcajilw9g4mjqgn3vr";
     };
     meta.homepage = "https://github.com/aaronhallaert/advanced-git-search.nvim/";
     meta.hydraPlatforms = [ ];
@@ -830,12 +830,12 @@ final: prev: {
 
   amp-nvim = buildVimPlugin {
     pname = "amp.nvim";
-    version = "2025-10-23";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "sourcegraph";
       repo = "amp.nvim";
-      rev = "621f1ca375fc2887d30a4ac32a8b6c582d28f9c0";
-      sha256 = "09f3md3khk5ccvhf897ddp387qjkvwwz5d9wjvlafb06cdixlagz";
+      rev = "48af7fd795f8ff763b45a63472d3a390a990c011";
+      sha256 = "16hm5y0cmag7xxbj3j0j7jgh4lvl1mcrbgbangv8hlhvq4ldariw";
     };
     meta.homepage = "https://github.com/sourcegraph/amp.nvim/";
     meta.hydraPlatforms = [ ];
@@ -1429,12 +1429,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "2025-11-24";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "e85019b3d2205aa2c57d997bae3b3b01d2c30ad8";
-      sha256 = "1gljcy1dpwa60b3pann8rmd712ijbkd7r3wy1hjkjdqxpc364257";
+      rev = "e05bcb99951d8ae4ecbf4ae053922fd2be6263a5";
+      sha256 = "165bsz0gq6fn4jj99vjpqg0pzk2p72w8pviwjz2dl1yjcijkh1nz";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.hydraPlatforms = [ ];
@@ -1780,12 +1780,12 @@ final: prev: {
 
   blink-ripgrep-nvim = buildVimPlugin {
     pname = "blink-ripgrep.nvim";
-    version = "2025-12-06";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "blink-ripgrep.nvim";
-      rev = "64e26b597303d9ed175f8ed832df8328731b93cd";
-      sha256 = "1pqy4878811pa4gbz5an127yl6i232p6848z68hfych7fjqy5k1w";
+      rev = "ca2ca3d4002736cbf5c31ee741cb60c6a388d4c8";
+      sha256 = "1wgiq2mv3w79sbs64myvmvgqvxi6z8ja6qq3091vy7zwipf0fxxq";
     };
     meta.homepage = "https://github.com/mikavilpas/blink-ripgrep.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3080,12 +3080,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "2025-11-26";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "c18a26cced383145e25fa5e003fd8c31af2b1332";
-      sha256 = "0m5j0cqhv92wlsv73nbx2k4y9b2jd1hqh1j4dvglr718w53w79hs";
+      rev = "930b865b6e1489a6eb0241a43e680cc04d4fa046";
+      sha256 = "1xvp2qlafwla4krbxrjpqknk7pz7fz4032pzfbj8jvx4k52ghbay";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.hydraPlatforms = [ ];
@@ -3575,12 +3575,12 @@ final: prev: {
 
   copilot-lua = buildVimPlugin {
     pname = "copilot.lua";
-    version = "2025-12-06";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "zbirenbaum";
       repo = "copilot.lua";
-      rev = "efe563802a550b7f1b7743b007987e97cba22718";
-      sha256 = "0q4n002fhjvd7by1x83b6ad9slyycmm87lzba19m05kahjzpf154";
+      rev = "a064570939f23ef155698654c98c81e0fc2dc54a";
+      sha256 = "0c7fz7r5ymhdf5h648sq7wgxdkf5zcz00cz49h6lvrijpyl1hv6d";
     };
     meta.homepage = "https://github.com/zbirenbaum/copilot.lua/";
     meta.hydraPlatforms = [ ];
@@ -4773,12 +4773,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "2025-12-07";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "f6c335926e514750f272b0af6adc937c505eac68";
-      sha256 = "18ja972bdvj2c1cpvbik2knzs70g5vrssbrasv5b2f60qss90xag";
+      rev = "35e3792158ebc2c81cf0f7ab36c1a1b428916712";
+      sha256 = "1j59jkv0x727rz4wsfjxj0sa6vjgywack5b4vlw9s16d86pyy44d";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.hydraPlatforms = [ ];
@@ -4799,12 +4799,12 @@ final: prev: {
 
   ecolog-nvim = buildVimPlugin {
     pname = "ecolog.nvim";
-    version = "2025-10-30";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "ph1losof";
       repo = "ecolog.nvim";
-      rev = "e4b2644a02d0b1c97a548ed93df6db13df90781f";
-      sha256 = "07a1d8gzd8bwzsadzy0lnb78w61qbicz2dndj1fhlnkdlyzhmsz5";
+      rev = "0053fb4f597d4f734b0ce0f84edc2e7a288bfc57";
+      sha256 = "1wxkrgar1nsdr8dcc34xwwph4krz9x6cgmxk1vbi6bqj2cfwkqz8";
     };
     meta.homepage = "https://github.com/ph1losof/ecolog.nvim/";
     meta.hydraPlatforms = [ ];
@@ -5583,12 +5583,12 @@ final: prev: {
 
   fzf-vim = buildVimPlugin {
     pname = "fzf.vim";
-    version = "2025-09-03";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "junegunn";
       repo = "fzf.vim";
-      rev = "879db51d0965515cdaef9b7f6bdeb91c65d2829e";
-      sha256 = "0s889l2vcq2mw6x2iiqx8kmma97k3zx2yazwpbdca93z9dsnk7k9";
+      rev = "ddc14a6a5471147e2a38e6b32a7268282f669b0a";
+      sha256 = "07n3g0gggpi3mpfikflr5vsmc63bkrzcv296xinhap3pivcryn4s";
     };
     meta.homepage = "https://github.com/junegunn/fzf.vim/";
     meta.hydraPlatforms = [ ];
@@ -7237,12 +7237,12 @@ final: prev: {
 
   kulala-nvim = buildVimPlugin {
     pname = "kulala.nvim";
-    version = "2025-12-07";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "mistweaverco";
       repo = "kulala.nvim";
-      rev = "b48c86f71f0f84a11cb3aab3b850c7409c74245f";
-      sha256 = "024j4i1pzplv9984hrq0sz6m2jflnv0vnvj0yrdyfmk8n5lc9bih";
+      rev = "b36aff673915391e415d4acc7c90ca6ca6891750";
+      sha256 = "18xi8lp76kzk22m13dm51nghmysqvjx7l8ijqf59m35112yc2q80";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/mistweaverco/kulala.nvim/";
@@ -7394,12 +7394,12 @@ final: prev: {
 
   lean-nvim = buildVimPlugin {
     pname = "lean.nvim";
-    version = "2025-12-01";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "Julian";
       repo = "lean.nvim";
-      rev = "3723ed8116dcc9d9d614c1651acebce1a8468c95";
-      sha256 = "1kffjsz40kf9vvgxqw4hdzvdarrpllxsgvpfmp64ia8b0ln8kl83";
+      rev = "dc5daebd094fbb40c4c3f235eb045987874da02a";
+      sha256 = "03945jas9ppf4k2xbgcm89hsg5khq5n9v0s6n9aam97x7h882xzw";
     };
     meta.homepage = "https://github.com/Julian/lean.nvim/";
     meta.hydraPlatforms = [ ];
@@ -7433,12 +7433,12 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "2025-11-25";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "ggandor";
       repo = "leap.nvim";
-      rev = "3c49d309d49d66a9feb0dd824353f186b3ee5efa";
-      sha256 = "14m0gvg3l685zvb19c8107mc4lzg987ynsj7n2j4vwswpc7lcr4b";
+      rev = "f19d43590c4b6d31188ee1ea2954d2b7558a9e11";
+      sha256 = "061ybi0w9v0w0raxkrv17ydrwbngzsl6kcjz17a8prlrd9lbrhdv";
     };
     meta.homepage = "https://github.com/ggandor/leap.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8109,12 +8109,12 @@ final: prev: {
 
   luau-lsp-nvim = buildVimPlugin {
     pname = "luau-lsp.nvim";
-    version = "2025-10-02";
+    version = "2025-12-12";
     src = fetchFromGitHub {
       owner = "lopi-py";
       repo = "luau-lsp.nvim";
-      rev = "42cd51e1a824074feb909ac2f79301b3eac46aab";
-      sha256 = "1bjldwfl8i3wqs0hzpglshjr1cqbhs4mdpwag7wfmrpllch0lcff";
+      rev = "a1a992cbf585786f26b5e21ee663e6c3d7214f7d";
+      sha256 = "0shvlbkw5d3dk6l058cq58910sx4wsmdylfsz7xq84vl7wn8piif";
     };
     meta.homepage = "https://github.com/lopi-py/luau-lsp.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8174,12 +8174,12 @@ final: prev: {
 
   mark-radar-nvim = buildVimPlugin {
     pname = "mark-radar.nvim";
-    version = "2024-06-04";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "winston0410";
       repo = "mark-radar.nvim";
-      rev = "94dd7092cf930087f9342874a56de7d6324a13b8";
-      sha256 = "0s5bzfrcd7mi3csvcwbpdzvw9b378z5jfivjfrg1z6hpwqm8m5n7";
+      rev = "5d837402cedfa0cf7cd035ed46d6029f0a737902";
+      sha256 = "1ap0bgwx8q8msq1p3r81bn98xb0p52xb08lbziklpr6g8x421g0a";
     };
     meta.homepage = "https://github.com/winston0410/mark-radar.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8200,12 +8200,12 @@ final: prev: {
 
   markdown-nvim = buildVimPlugin {
     pname = "markdown.nvim";
-    version = "2025-11-27";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "tadmccorkle";
       repo = "markdown.nvim";
-      rev = "1a16542bc3e3faf079b4d38b467a71356c7ea2f4";
-      sha256 = "06yjzwmnsk63iq7q3fd8mdld6vjzjc9g5l01lgs9chf31gk599hb";
+      rev = "602a9d7cdbb9e0c22fc9f08c577deaa2450e4458";
+      sha256 = "08iw0c34ha3x61x6d3xp59grhljk0vxi5j6z46q1g0mgfg8bmxgg";
     };
     meta.homepage = "https://github.com/tadmccorkle/markdown.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8266,12 +8266,12 @@ final: prev: {
 
   mason-lspconfig-nvim = buildVimPlugin {
     pname = "mason-lspconfig.nvim";
-    version = "2025-12-01";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "mason-org";
       repo = "mason-lspconfig.nvim";
-      rev = "0b9bb925c000ae649ff7e7149c8cd00031f4b539";
-      sha256 = "0cg174xnzpy1xh5j9gws5dzbfxbg5hzy2g3vf09l12c60nw42rbs";
+      rev = "c55bd8a8fb191e24176c206a7af1dd51ce7276a5";
+      sha256 = "10vy9xdwcjfx786ixf64zx8n8prnmnx7y0xlchyb98awy5nzap46";
     };
     meta.homepage = "https://github.com/mason-org/mason-lspconfig.nvim/";
     meta.hydraPlatforms = [ ];
@@ -8565,12 +8565,12 @@ final: prev: {
 
   mini-clue = buildVimPlugin {
     pname = "mini.clue";
-    version = "2025-11-23";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.clue";
-      rev = "c465495a962d8bcca1718666ec33769b6f6969ad";
-      sha256 = "0zplpsyirzlgzpxsz0s0v5989zg93zia42jh0dv2vpafwjiq9673";
+      rev = "d96fef9db8fcb38c058f2edb2eeb69cb8b2d462a";
+      sha256 = "0yl0p4i599cwp8i2h466qyvqjv4vg8vdcpy0g87r8wkp46344460";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.clue/";
     meta.hydraPlatforms = [ ];
@@ -8578,12 +8578,12 @@ final: prev: {
 
   mini-cmdline = buildVimPlugin {
     pname = "mini.cmdline";
-    version = "2025-12-07";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.cmdline";
-      rev = "c96216461df3b02abca31a0e360847750357137a";
-      sha256 = "0mn5fj81i7393w639cfbm9hz01l6rvnc1as4nlyx2nikml1jkzqy";
+      rev = "2dfa134199ba80aa4a55bc2601ad533e045d426e";
+      sha256 = "0xwzyf1kvzik9k50fb93d80wv8rd9py3h0qx23gsgz36lynhbi2p";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.cmdline/";
     meta.hydraPlatforms = [ ];
@@ -8695,12 +8695,12 @@ final: prev: {
 
   mini-files = buildVimPlugin {
     pname = "mini.files";
-    version = "2025-11-11";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.files";
-      rev = "26baa6215c2e5c40ba7fe82685d827fe8e5c68c8";
-      sha256 = "1c9x609kg8gg8c0nw1hgp17f08gslvw2b15cy3b5ply4n5zrn1ci";
+      rev = "d6422afa153947ab776a243800de79f66c099a8e";
+      sha256 = "08qhq55xd9akgccrfp3ly841j7zii5fijixnv2ph5jag0mi9zzqi";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.files/";
     meta.hydraPlatforms = [ ];
@@ -8864,12 +8864,12 @@ final: prev: {
 
   mini-notify = buildVimPlugin {
     pname = "mini.notify";
-    version = "2025-11-11";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.notify";
-      rev = "135dcfdaf3826a7d2ba8fcf760d07d3bdb5d34e5";
-      sha256 = "1rfkcjhagd204khpgq9xycq6y32h480ksfzkw3d4mdrqs69yfcxf";
+      rev = "29ec27f60bf4b63e447c851d9061c434d80795a6";
+      sha256 = "13wvfk4br4nmk3y6g3kkgcy56g4x2xlafdcyn6gf7ak79sgmxlii";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.notify/";
     meta.hydraPlatforms = [ ];
@@ -8877,12 +8877,12 @@ final: prev: {
 
   mini-nvim = buildVimPlugin {
     pname = "mini.nvim";
-    version = "2025-12-07";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-mini";
       repo = "mini.nvim";
-      rev = "e27fcecf6cbffd8ed391bdf0eb746fdb5b9bfa44";
-      sha256 = "0by1wik1yz3zhp0lfis7g58qgw3686qrab97v99nlprap45ari72";
+      rev = "c889667a9d73b106bd303a043eb37a91da4a41a2";
+      sha256 = "0669i5jq802arnv5ann8ml77kvnm7ll9xspmc042qjs9f91z9la1";
     };
     meta.homepage = "https://github.com/nvim-mini/mini.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9059,12 +9059,12 @@ final: prev: {
 
   minuet-ai-nvim = buildVimPlugin {
     pname = "minuet-ai.nvim";
-    version = "2025-11-22";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "milanglacier";
       repo = "minuet-ai.nvim";
-      rev = "cb37724d9513759ca2e907ab541424358fb2a90b";
-      sha256 = "00ibbrf95dx19vd9j1mvym8jz9vq6jgs2b0j1fgqg7sji7amd6kb";
+      rev = "554cb5234ffc1e504336f3bc8f90f2cb89f96157";
+      sha256 = "0ixnga13xna42s5vn22cjhdycimk2dpgg27y14500d1kb3alx3a3";
     };
     meta.homepage = "https://github.com/milanglacier/minuet-ai.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9228,12 +9228,12 @@ final: prev: {
 
   multicursor-nvim = buildVimPlugin {
     pname = "multicursor.nvim";
-    version = "2025-11-17";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "jake-stewart";
       repo = "multicursor.nvim";
-      rev = "a6cf4e7daaf10a6b14bb7838caf779f0de5070cd";
-      sha256 = "0gx11qy6ff74d9qav3klggjvld5qn9b51j4jsdqmh8r2pbr6y5ay";
+      rev = "a0ea3303a6c4b233cf3272fb1e358d4c842e5260";
+      sha256 = "1yw17ahwyqirygh69hfc00q790ywwxrz0pc5xwr3s811yp51j12f";
     };
     meta.homepage = "https://github.com/jake-stewart/multicursor.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9540,12 +9540,12 @@ final: prev: {
 
   neo-tree-nvim = buildVimPlugin {
     pname = "neo-tree.nvim";
-    version = "2025-12-07";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "nvim-neo-tree";
       repo = "neo-tree.nvim";
-      rev = "e45d8999b67a4e24307e1f742cb4365b3d2aa105";
-      sha256 = "1nrwhlhnmxa2rq4fy0y3pxnywc180q9m5lanhjhana49czjw4igm";
+      rev = "7a6f14c6edde0921333005cd738309b70138964b";
+      sha256 = "02pjsnk3iqflb0vv9skk4bzcf29ns8nigkjs78paaqd8ih2l2r0r";
     };
     meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9566,12 +9566,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "2025-12-07";
+    version = "2025-12-12";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "3c1b589a73f4a73fed63d017626acd2c10d0a8f8";
-      sha256 = "1siw9z7a5dlw02bnndj978cis2b2c96n1kp4zsag4mcv1nzfnshw";
+      rev = "642b35b76dd6a900d75d1bcc4108e1918ad3ca1c";
+      sha256 = "0i785za2763l39jljyg608gfr3vxm8mwpnf7w9bxsq4n2yry2c9v";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.hydraPlatforms = [ ];
@@ -9644,12 +9644,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "2025-12-02";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "300949af63fa48cb6bc8d93822b78cb9dbb4fd75";
-      sha256 = "1n3dip9n4r9hldbhm67xpv1g79jp3h1p5yif1pk46hl4zxvpv9wj";
+      rev = "8c75d6d010a5b6d28bc50f2976fe9f341cf268bc";
+      sha256 = "05q4lsai5vnj4swz1nhd21pjvi25vghiql9gdrzjf69ndda6rb3h";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.hydraPlatforms = [ ];
@@ -9919,12 +9919,12 @@ final: prev: {
 
   neotest-golang = buildVimPlugin {
     pname = "neotest-golang";
-    version = "2025-11-17";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "fredrikaverpil";
       repo = "neotest-golang";
-      rev = "b982da5f39980797c1bdec875d688a302245f31f";
-      sha256 = "0x2a8zwm5hfyq748jsfk6qsb04zx09m7fglfcmbg516jbfs6phbz";
+      rev = "37e400cfe9d193e508b1a512e96cbef83b08deb6";
+      sha256 = "05749a7xpfrngn8qbpw4dbghqq1z5zrlnx0bgq5wc1ssn8jv5238";
     };
     meta.homepage = "https://github.com/fredrikaverpil/neotest-golang/";
     meta.hydraPlatforms = [ ];
@@ -9972,12 +9972,12 @@ final: prev: {
 
   neotest-java = buildVimPlugin {
     pname = "neotest-java";
-    version = "2025-12-04";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "rcasia";
       repo = "neotest-java";
-      rev = "d81e11daeddc6aff713258fa422df8c3de5047c7";
-      sha256 = "0xw9617fcqjghd6ab03nvrcqsxld8b2xz3l13bfn44mikqkxln2f";
+      rev = "bf3f0f9dc972e36c86798208c205c6a575b72f4b";
+      sha256 = "1h1kqi25yj81gh4yzn7vyhfl50glm9xfmm4p4gxbnn2f52xmkh91";
     };
     meta.homepage = "https://github.com/rcasia/neotest-java/";
     meta.hydraPlatforms = [ ];
@@ -10141,12 +10141,12 @@ final: prev: {
 
   neotest-vitest = buildVimPlugin {
     pname = "neotest-vitest";
-    version = "2025-11-27";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "marilari88";
       repo = "neotest-vitest";
-      rev = "2ffa766fb6959c217ef803d16aad118caddbc008";
-      sha256 = "0a240snrq9ijilawwmkldq3a87ax86rix3hb7y3xhnk3mhq39033";
+      rev = "8bc784d319889a39c7ed8045ff7b0f12770c7b54";
+      sha256 = "01d304iprsfjfplr0s5vwwg1lcyrks039qfzzbpba3sdcxdq8r3i";
     };
     meta.homepage = "https://github.com/marilari88/neotest-vitest/";
     meta.hydraPlatforms = [ ];
@@ -10206,12 +10206,12 @@ final: prev: {
 
   neovim-tips = buildVimPlugin {
     pname = "neovim-tips";
-    version = "2025-11-30";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "saxon1964";
       repo = "neovim-tips";
-      rev = "b2cb1063017a368e935cbdb1d1905737285e8d67";
-      sha256 = "13qhxqpj55hyz5lw510lknyr2pdr2pnwbjhp0694imgdj1nq5gzv";
+      rev = "7ab9c2eb7a4a183f8f24cea97c4ab7a25d72e3c5";
+      sha256 = "0vpxdkwmfxqz6l6i69yvkymbz456vi5s1lp4gppfx8s443gqwqil";
     };
     meta.homepage = "https://github.com/saxon1964/neovim-tips/";
     meta.hydraPlatforms = [ ];
@@ -10700,12 +10700,12 @@ final: prev: {
 
   nvim-autopairs = buildVimPlugin {
     pname = "nvim-autopairs";
-    version = "2025-10-12";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "windwp";
       repo = "nvim-autopairs";
-      rev = "7a2c97cccd60abc559344042fefb1d5a85b3e33b";
-      sha256 = "1paswbxyhfz86y0sq2jig4mgnpi6hi0qnb9lf1rwqn5plgb204ki";
+      rev = "d9e44e54384e5b0f3536339c65484f2e41b528e3";
+      sha256 = "1g8cv6xixnbmlj7a86xar1168g6n0l9n4lj8p8xn63iskzrjjx00";
     };
     meta.homepage = "https://github.com/windwp/nvim-autopairs/";
     meta.hydraPlatforms = [ ];
@@ -11038,12 +11038,12 @@ final: prev: {
 
   nvim-early-retirement = buildVimPlugin {
     pname = "nvim-early-retirement";
-    version = "2025-12-06";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-early-retirement";
-      rev = "82d297f56bccc5c380395b484fe0d1cd37f80d13";
-      sha256 = "1hjkwgrv379cbbis1lm1bj1d2j6xb5v6h4yv74hvzsqas58wlm6b";
+      rev = "702c18c66673fe068e5112e479027ca348266871";
+      sha256 = "18r32cgsa267p3jfynvbn92mb9l5n0ls7fphinvxr29iiaw39yws";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-early-retirement/";
     meta.hydraPlatforms = [ ];
@@ -11103,12 +11103,12 @@ final: prev: {
 
   nvim-genghis = buildVimPlugin {
     pname = "nvim-genghis";
-    version = "2025-12-06";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-genghis";
-      rev = "946be116814dba45606d2dcf585361a211312550";
-      sha256 = "0p1l40r3q2iy0nfhy9g9s7bjs0jqrz46z5zrr6hjim5yw2kf8zgj";
+      rev = "09b7b5f9f58683226cfa3ed75c0df7c66f5f2f4b";
+      sha256 = "125zvhlg8l88npa1a41fz3cjn6jpg9i7an6jx0i0i7l364307jr6";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-genghis/";
     meta.hydraPlatforms = [ ];
@@ -11207,12 +11207,12 @@ final: prev: {
 
   nvim-java = buildVimPlugin {
     pname = "nvim-java";
-    version = "2025-12-06";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "nvim-java";
       repo = "nvim-java";
-      rev = "389ef7c938f89730f112054132d6a08c180733af";
-      sha256 = "0rpxami1iv2jvyckdkw6r0l1120i266j6631m1m9ir2ag3b3mg2p";
+      rev = "d196b25eda89ae957110f2966d1753889dc197b2";
+      sha256 = "078wz6yykfp5k7w1rxcazcjhg87zi4q7k43421lgx1b8259qcs7k";
     };
     meta.homepage = "https://github.com/nvim-java/nvim-java/";
     meta.hydraPlatforms = [ ];
@@ -11363,12 +11363,12 @@ final: prev: {
 
   nvim-lint = buildVimPlugin {
     pname = "nvim-lint";
-    version = "2025-12-06";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "mfussenegger";
       repo = "nvim-lint";
-      rev = "ebe535956106c60405b02220246e135910f6853d";
-      sha256 = "0qvx4rmm2jryslaba6889pyv66b2a7awi67bq5b9c8kbsb2qdlfg";
+      rev = "897f7771c1ca4b11659dfe372d9376acd9fe3097";
+      sha256 = "0c3qdviaqzpigw6dv8imacbqk9d4ifyxl1sx109jkxnbwabaj9ri";
     };
     meta.homepage = "https://github.com/mfussenegger/nvim-lint/";
     meta.hydraPlatforms = [ ];
@@ -11415,12 +11415,12 @@ final: prev: {
 
   nvim-lspconfig = buildVimPlugin {
     pname = "nvim-lspconfig";
-    version = "2025-12-07";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "neovim";
       repo = "nvim-lspconfig";
-      rev = "a2bd1cf7b0446a7414aaf373cea5e4ca804c9c69";
-      sha256 = "09qqii1cz0vxw9wrym4lxp91bx7wkijm6m8fg45i56nbypdfchc4";
+      rev = "7af6f57d517d8cc68f249e0d27364c188a097812";
+      sha256 = "1mlb8778pv5s7hf4agzjf7cvpj7axn9pa6g3haddqgr6bpxiinli";
     };
     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
     meta.hydraPlatforms = [ ];
@@ -11597,12 +11597,12 @@ final: prev: {
 
   nvim-origami = buildVimPlugin {
     pname = "nvim-origami";
-    version = "2025-12-07";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-origami";
-      rev = "ca985b4101c4a6e899bed30bd3ec01ecf27fd003";
-      sha256 = "03h6a90wfvia2j3s6y4rrph25xssi7vjlsfpg2fj77sxp3i5zglx";
+      rev = "5d8bc3d4a089e363e508c8a0f5cd187c2871014e";
+      sha256 = "1h3wjg4i9rp8gy6n20404s049z62sxb101di5gv0rn37mb11qkis";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-origami/";
     meta.hydraPlatforms = [ ];
@@ -11714,12 +11714,12 @@ final: prev: {
 
   nvim-rip-substitute = buildVimPlugin {
     pname = "nvim-rip-substitute";
-    version = "2025-12-06";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-rip-substitute";
-      rev = "3a9fbae9b8afa3567f6f3c761407c5b4dcafb5df";
-      sha256 = "1f3j763qhbvxa7n4gwjhm1g75fyps6a4sg6wbb8q1g28prwp5dl5";
+      rev = "37640813bdd57a403df541cb47a1adfdd352e27f";
+      sha256 = "1b108nghvacg15n6vnqv501r11p33nf4cravpzk0hb7q95zwb608";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-rip-substitute/";
     meta.hydraPlatforms = [ ];
@@ -11727,12 +11727,12 @@ final: prev: {
 
   nvim-scissors = buildVimPlugin {
     pname = "nvim-scissors";
-    version = "2025-12-06";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-scissors";
-      rev = "34dd57ef6b7eb28cf7c02b25a3ad76357bfa88a3";
-      sha256 = "152hffm28iqk2yy1jrh5rs764ismvvj0bqxvs9yggn58dl5fjpji";
+      rev = "167c3001abffeb92ca7b4ea72aece654213a357b";
+      sha256 = "00ngfjpc2v22wv8xrqb987v3wk348kiqdb520islajjab3ni0c6r";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-scissors/";
     meta.hydraPlatforms = [ ];
@@ -11831,12 +11831,12 @@ final: prev: {
 
   nvim-spider = buildVimPlugin {
     pname = "nvim-spider";
-    version = "2025-12-06";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-spider";
-      rev = "fee510b092581a24881f72d64c0efa3fd744c556";
-      sha256 = "00cih33v96028k17irm6f5q6mkiv3pa1qf4glxgydy3pbrmih5ai";
+      rev = "fed9f683db005e6eb676e11a615b0e249a21142e";
+      sha256 = "1m0jhbkwxbpsxbjmvfi35fjy1l68f7dn2w6v29jns9gayn4v0yky";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-spider/";
     meta.hydraPlatforms = [ ];
@@ -11844,12 +11844,12 @@ final: prev: {
 
   nvim-surround = buildVimPlugin {
     pname = "nvim-surround";
-    version = "2025-10-25";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "kylechui";
       repo = "nvim-surround";
-      rev = "fcfa7e02323d57bfacc3a141f8a74498e1522064";
-      sha256 = "0jnrxsiyid1g63px4rmjs4kbzgjpqw636fffkigvhb813nl0vw0i";
+      rev = "a0f5ab44268d22c8b0b19cb89fd9cabbd21e361c";
+      sha256 = "16hpxmcpqjfq10lldviiqhy7p7kx04qygrqkchp0bc3278p89m43";
     };
     meta.homepage = "https://github.com/kylechui/nvim-surround/";
     meta.hydraPlatforms = [ ];
@@ -11896,12 +11896,12 @@ final: prev: {
 
   nvim-tinygit = buildVimPlugin {
     pname = "nvim-tinygit";
-    version = "2025-12-06";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-tinygit";
-      rev = "d9312cd22bf56213116cac70cad22cbc3537f351";
-      sha256 = "1l7lmvr4rss8bsab5dd2hfrv371dzlb26vfqryq6q8swafj9d1v8";
+      rev = "21e1edba8ae2d87ec6b2fa981676887d6546223d";
+      sha256 = "1ahi3s1vj297yc7w4n2idn6qy9cwsxb5cpgsmykdscx6nxzyp5xd";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-tinygit/";
     meta.hydraPlatforms = [ ];
@@ -11909,12 +11909,12 @@ final: prev: {
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "2025-12-02";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
-      rev = "59088b96a32ea47caf4976e164dbd88b86447fb7";
-      sha256 = "043ddk97mzp431j6r6bcaaca1mrbq2yjswpkw9r3sahgxgjqw9km";
+      rev = "eb33612bff2fb31f54946fb5dcadc89e905e81ec";
+      sha256 = "09xiph5m5a6vay10shzy48a5k5scxhhhk3f0nxfq4c10m9c9f836";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-tree.lua/";
     meta.hydraPlatforms = [ ];
@@ -12117,12 +12117,12 @@ final: prev: {
 
   nvim-various-textobjs = buildVimPlugin {
     pname = "nvim-various-textobjs";
-    version = "2025-12-06";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "chrisgrieser";
       repo = "nvim-various-textobjs";
-      rev = "e68281faf0c6433db92abe1600107954f07c1512";
-      sha256 = "0ajznqkbl1kl2bqwqbxl27gz9plblilhl9b6ak4zvc3kidz8zsp3";
+      rev = "1b4a5c7f5bbe0b95c35fb9a7a6886670c54c4d8b";
+      sha256 = "07d2s04m4l8kvc0fk9m41sd20vhxm1gpvh0v9l9kgpb3b1l34iw9";
     };
     meta.homepage = "https://github.com/chrisgrieser/nvim-various-textobjs/";
     meta.hydraPlatforms = [ ];
@@ -12273,12 +12273,12 @@ final: prev: {
 
   obsidian-nvim = buildVimPlugin {
     pname = "obsidian.nvim";
-    version = "2025-12-07";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "obsidian-nvim";
       repo = "obsidian.nvim";
-      rev = "6939efc2c7145cf83644192c588eccd935b57826";
-      sha256 = "08darsyyxhagvxviwfs6bfpkn66xkjwwm355nsw5qm23fc67yghv";
+      rev = "e5464f65a5b69bfa8bc7d0dfe651916250ecc3dd";
+      sha256 = "12ss4ivj9pwmgy245khy4j42px4c6zqncapvh9a9y78dg5r5anw2";
     };
     meta.homepage = "https://github.com/obsidian-nvim/obsidian.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12312,12 +12312,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "2025-12-06";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "6f8a27847328e55582733cbe3ff43c449f0b881d";
-      sha256 = "1jnjxc3qnwwvixdji87g296svizj4r1lnviivjari0ks4rm6q6gc";
+      rev = "fb072b0dd58c467ae81c7bec581fbc8f07418d7c";
+      sha256 = "0jsb6h1j8v7800h4bbw8afw876kpcb3lz9rsfnwrwkg2brni5jqr";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12481,12 +12481,12 @@ final: prev: {
 
   onedarkpro-nvim = buildVimPlugin {
     pname = "onedarkpro.nvim";
-    version = "2025-09-30";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "olimorris";
       repo = "onedarkpro.nvim";
-      rev = "eeac8847a46a02c4de4e887c4c6d34b282060b5d";
-      sha256 = "1656gvx1ypzfdgrkkw5hh73mjwdcslyid4jm7sxhp6v10a66imkk";
+      rev = "99933afd643b64ddac84d9bb74792d0ceaf38b5f";
+      sha256 = "0iw3j1hgly130yi3hl3196k20mnhjaqrxgzgcq6k8vam05xwzjlh";
     };
     meta.homepage = "https://github.com/olimorris/onedarkpro.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12546,12 +12546,12 @@ final: prev: {
 
   opencode-nvim = buildVimPlugin {
     pname = "opencode.nvim";
-    version = "2025-12-04";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "NickvanDyke";
       repo = "opencode.nvim";
-      rev = "963fad75f794deb85d1c310d2e2cb033da44f670";
-      sha256 = "0wa43jx3f1lgx2vabl8q4mk3zi7fpdv4r0p49g77kd190cgar8ww";
+      rev = "8b737e45b8e665a0c1111d615b314951d8168a44";
+      sha256 = "02hwv2k0973mkxm2yxsnxrhhm85yxwp7xlla6pcs3v96i3995c4a";
     };
     meta.homepage = "https://github.com/NickvanDyke/opencode.nvim/";
     meta.hydraPlatforms = [ ];
@@ -12611,12 +12611,12 @@ final: prev: {
 
   otter-nvim = buildVimPlugin {
     pname = "otter.nvim";
-    version = "2025-10-07";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "jmbuhr";
       repo = "otter.nvim";
-      rev = "fc0aa35b1985077d11a20ddf4006bf40f2cd7397";
-      sha256 = "010yfxip47mrg01zbmfy9pqhs3yncrj6qp0dz35wi3zw3xpl3vxh";
+      rev = "50d2f22998eab05f410ba8c6499f1637699f2505";
+      sha256 = "1zc4w2mw353r98y7qdmr0ykj569ynfjwb8zz2rfggp9jwpvn7bzb";
     };
     meta.homepage = "https://github.com/jmbuhr/otter.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13146,12 +13146,12 @@ final: prev: {
 
   project-nvim = buildVimPlugin {
     pname = "project.nvim";
-    version = "2025-12-06";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "DrKJeff16";
       repo = "project.nvim";
-      rev = "2a9371bdce1f87bad7774c26f9170681c20ba7c8";
-      sha256 = "1zymahkrr6fqvlk202arxpfgbw94qs6xfirfdm44n53a9saw2asi";
+      rev = "c329aa76f54f38c92330c70fd039cf18fe2eb08b";
+      sha256 = "1p7i1n84j3fhlzynwc3vx83q3y6vi4iwrj0gb6aql8kq05041zl2";
     };
     meta.homepage = "https://github.com/DrKJeff16/project.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13407,12 +13407,12 @@ final: prev: {
 
   range-highlight-nvim = buildVimPlugin {
     pname = "range-highlight.nvim";
-    version = "2025-06-20";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "winston0410";
       repo = "range-highlight.nvim";
-      rev = "f54aec737f138e52c187a8bea77b41347fd86f12";
-      sha256 = "0pva6pc6crnvf6iz7rg0qgfp6gjrj33pn2z92q6abfq19mw9mmyb";
+      rev = "097103da6550c2a34c029971c3d7da63d3fef320";
+      sha256 = "0ra5sszlvs0sc9fd801ls109i7jx2ammcg16f0hjagrnp357cz89";
     };
     meta.homepage = "https://github.com/winston0410/range-highlight.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13563,12 +13563,12 @@ final: prev: {
 
   render-markdown-nvim = buildVimPlugin {
     pname = "render-markdown.nvim";
-    version = "2025-12-03";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "MeanderingProgrammer";
       repo = "render-markdown.nvim";
-      rev = "b2b135347e299ffbf7f4123fb7811899b0c9f4b8";
-      sha256 = "1l21xxqi01nssdgsma3gz4ihxyhkxa6qlphsw89vfbdngpavl9lg";
+      rev = "26097a4eb95b391d0308c1b77cce89b28bbc9916";
+      sha256 = "0sy1fhv1nhi3simksb34wb6cdwvy0qhcif4b7iy1f9rcwwxrdpbx";
     };
     meta.homepage = "https://github.com/MeanderingProgrammer/render-markdown.nvim/";
     meta.hydraPlatforms = [ ];
@@ -13694,12 +13694,12 @@ final: prev: {
 
   roslyn-nvim = buildVimPlugin {
     pname = "roslyn.nvim";
-    version = "2025-12-04";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "seblyng";
       repo = "roslyn.nvim";
-      rev = "ab60e7e674992e12a5f54e5b8e948d8fa28347cb";
-      sha256 = "1lrgwpgm2lgzpk9c2q5mmzrah3g5mpssk07w9la8fmb477pkp9f7";
+      rev = "1ebc9393d3e577d9f68102f14d98b2e4e7f15644";
+      sha256 = "0jbgxyrv59pf2n4xy821vcbwiahi4nal642nrpiwymzwya355adh";
     };
     meta.homepage = "https://github.com/seblyng/roslyn.nvim/";
     meta.hydraPlatforms = [ ];
@@ -14384,12 +14384,12 @@ final: prev: {
 
   splitjoin-vim = buildVimPlugin {
     pname = "splitjoin.vim";
-    version = "2025-11-08";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "AndrewRadev";
       repo = "splitjoin.vim";
-      rev = "01d932de8408284363e4b6be0be669373023720f";
-      sha256 = "0a02q42mmj4brdfsz28i1dac1nbxl8abh2bfcv7d7jxs2912lk9c";
+      rev = "9ce4fb4f0538cff02a57a393057b7ab371324483";
+      sha256 = "0sqf44dmzvhwdh1mf74gvpvfjvg0ca13pdbcbvxlwhjhmhjrkmpp";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/AndrewRadev/splitjoin.vim/";
@@ -15612,12 +15612,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "2025-11-24";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "7985367648766bccd21c8bb730cbc173f30b98d8";
-      sha256 = "1p6gj325wm64ygyj5d31rc5gknxyby2zsj99b6z20y1phgpcmh3a";
+      rev = "0347c54827694e85f4880233eefd71be3978e439";
+      sha256 = "0ajp6liqkq22428cz1kr5zb3pnx2z8006gkmgn450yi2c51y4pmv";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.hydraPlatforms = [ ];
@@ -15625,12 +15625,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "2025-11-24";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "e9d1c6b2359edb8281fe39413539daa570dac196";
-      sha256 = "0lrcjx1ldf4hln6j9ng1zgv2rb0hlan5kxf81b0iyawad647wpcw";
+      rev = "f049680fbfa212084d8ac2fda37f340b99b16070";
+      sha256 = "0niha9db7ajd8bwc2l5p2pi42wyy45gaxj2zzigl48x32qkcp4pq";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.hydraPlatforms = [ ];
@@ -15848,12 +15848,12 @@ final: prev: {
 
   treesj = buildVimPlugin {
     pname = "treesj";
-    version = "2025-09-15";
+    version = "2025-12-08";
     src = fetchFromGitHub {
       owner = "Wansmer";
       repo = "treesj";
-      rev = "4770492244ccecdc9b01e0e81fa8f2f6b4a23841";
-      sha256 = "06c8ld7kj4qrphsp2x71qcxjfvxkfbhnx6i7hv8vga71xka4gjjw";
+      rev = "186084dee5e9c8eec40f6e39481c723dd567cb05";
+      sha256 = "1rq8i8901j03mki778z7nsw9f79cpmmwqx6pjkdj9nb6db57njsn";
     };
     meta.homepage = "https://github.com/Wansmer/treesj/";
     meta.hydraPlatforms = [ ];
@@ -15861,12 +15861,12 @@ final: prev: {
 
   treewalker-nvim = buildVimPlugin {
     pname = "treewalker.nvim";
-    version = "2025-12-07";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "aaronik";
       repo = "treewalker.nvim";
-      rev = "85e79f665ac9ba95488d4b289d69c22227188286";
-      sha256 = "0nfiigaczxil55qsrd6ybdm873yla60acs0a8kgrzw40vg8k98lj";
+      rev = "c1028cb50ba61ac21c712fa1a8b7a121cf256512";
+      sha256 = "119h5gaiicvnzxnsr812y4nqvhxdy746pjwii2rncyhzd9bddja3";
     };
     meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
     meta.hydraPlatforms = [ ];
@@ -16239,12 +16239,12 @@ final: prev: {
 
   unison = buildVimPlugin {
     pname = "unison";
-    version = "2025-12-05";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "unisonweb";
       repo = "unison";
-      rev = "d884da2a6bfd0f78b920cf08f583ddeadaaa5c02";
-      sha256 = "0sih47754iki36grx8qqdhhg4yjw1ck2hlqyycmn3njac8xk5x9q";
+      rev = "004fe25ac45224557b7bfc8806ad291bc063bada";
+      sha256 = "14fd2acad6ag39hipir0dckyagvciwvf96gipkv2rp0w7wzfdyax";
     };
     meta.homepage = "https://github.com/unisonweb/unison/";
     meta.hydraPlatforms = [ ];
@@ -17201,12 +17201,12 @@ final: prev: {
 
   vim-buftabline = buildVimPlugin {
     pname = "vim-buftabline";
-    version = "2020-12-13";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "ap";
       repo = "vim-buftabline";
-      rev = "73b9ef5dcb6cdf6488bc88adb382f20bc3e3262a";
-      sha256 = "1vs4km7fb3di02p0771x42y2bsn1hi4q6iwlbrj0imacd9affv5y";
+      rev = "6cdb6ae69a0dbccbed5683adfe79be810df6d661";
+      sha256 = "0767ljqhm6m4nfr0qnwzwjk8rd5dzh09l4aqb53y6vdwdnbyzcm9";
     };
     meta.homepage = "https://github.com/ap/vim-buftabline/";
     meta.hydraPlatforms = [ ];
@@ -18410,12 +18410,12 @@ final: prev: {
 
   vim-gitgutter = buildVimPlugin {
     pname = "vim-gitgutter";
-    version = "2025-12-04";
+    version = "2025-12-05";
     src = fetchFromGitHub {
       owner = "airblade";
       repo = "vim-gitgutter";
-      rev = "2e7e88b975d3111cc08b67cca6fad7806ac13104";
-      sha256 = "1x5igaysm5ndyqg28sa096nkwqdd2ny4iqpm9ynv9l9vk7x24z5r";
+      rev = "0acb772e76064cc406664ab595b58b3fac76488a";
+      sha256 = "0kc77m06qknxbw980c46lw1cm66zs9vkcm3rq94p016qbxjj72xd";
     };
     meta.homepage = "https://github.com/airblade/vim-gitgutter/";
     meta.hydraPlatforms = [ ];
@@ -19179,12 +19179,12 @@ final: prev: {
 
   vim-just = buildVimPlugin {
     pname = "vim-just";
-    version = "2025-10-21";
+    version = "2025-12-10";
     src = fetchFromGitHub {
       owner = "NoahTheDuke";
       repo = "vim-just";
-      rev = "c13e317dda76ea01c2521cbed2a5c552a96951bd";
-      sha256 = "0c3ywicf0c4z2r633flz9is73008phzcfs5bp2iv3gk6cr7i51m1";
+      rev = "11b0f3177e2854cafa0c4baef5329e7d0f0dccbd";
+      sha256 = "04y6pi8bm729ngbh7rfmwiqjh53xc5s8n8dbdij246mq3vxvq9cw";
     };
     meta.homepage = "https://github.com/NoahTheDuke/vim-just/";
     meta.hydraPlatforms = [ ];
@@ -19465,12 +19465,12 @@ final: prev: {
 
   vim-lsp-settings = buildVimPlugin {
     pname = "vim-lsp-settings";
-    version = "2025-12-04";
+    version = "2025-12-12";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "vim-lsp-settings";
-      rev = "1b01a8290b5fd00eb7f36b194589b01ff961f0e0";
-      sha256 = "14qgai3vcmczlb616xr5i1bcq1j15src7jn39zn07qs2h2prnr18";
+      rev = "3b95615e4c7c78e739285b49ce89b2d2c4bf3928";
+      sha256 = "0rwq0ahd0a8m2sj4ck84vkicq8a4y4id8zq29p2z5bp608pfn4gf";
     };
     meta.homepage = "https://github.com/mattn/vim-lsp-settings/";
     meta.hydraPlatforms = [ ];
@@ -22795,12 +22795,12 @@ final: prev: {
 
   yats-vim = buildVimPlugin {
     pname = "yats.vim";
-    version = "2025-08-17";
+    version = "2025-12-09";
     src = fetchFromGitHub {
       owner = "HerringtonDarkholme";
       repo = "yats.vim";
-      rev = "9507e827a1bfa9d136ca8f6539814a9597c13b29";
-      sha256 = "1l96vszc6mxrjyfh4cnv7b79jvnnypi995cz4qq5n0l8ldwhqr6b";
+      rev = "2d9b95b91b9f72bb1769951841b32d2a879d3cd7";
+      sha256 = "1awx5j3bcl9lmgxdrwiky92ily23bqq5ghb7ss6ckfbhlmvp9vsy";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
@@ -22809,12 +22809,12 @@ final: prev: {
 
   yazi-nvim = buildVimPlugin {
     pname = "yazi.nvim";
-    version = "2025-12-07";
+    version = "2025-12-11";
     src = fetchFromGitHub {
       owner = "mikavilpas";
       repo = "yazi.nvim";
-      rev = "1e92a6dff8cb67c89d10f309043dba6e8e1ab343";
-      sha256 = "0b65bwnrfqmxvwq47b4rsknn4sxz3gqrngyqfmp80kgl9mlsgm31";
+      rev = "e1b271accab8d42bc717556d55d7a816c5324ff1";
+      sha256 = "17qkawcv9cv8g6hbd95s4jdz7z1c7n8v3j3jhbfr6r5qgf02i4kh";
     };
     meta.homepage = "https://github.com/mikavilpas/yazi.nvim/";
     meta.hydraPlatforms = [ ];
