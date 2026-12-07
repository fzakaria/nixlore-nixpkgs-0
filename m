From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/25] vimPlugins: update on 2026-12-07
Date: Mon, 07 Dec 2026 17:51:51 +0000
Message-ID: <598848.patch.9f2a933137ed@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/9f2a933137edcfbc82568e58083d62580bd1f7ae
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 424 +++++++++---------
 1 file changed, 212 insertions(+), 212 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 5f22c0503aba..ecc13e4ebf55 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -461,12 +461,12 @@ final: prev: {
 
   SchemaStore-nvim = buildVimPlugin {
     pname = "SchemaStore.nvim";
-    version = "0-unstable-2026-11-22";
+    version = "0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "b0o";
       repo = "SchemaStore.nvim";
-      rev = "ffbe34a31de0cf696f688e7d9e226dc5b86b4323";
-      hash = "sha256-X/tefvPG9g+kcTeHsbURVdtBJImJb64P4wNVRQtOVss=";
+      rev = "29a31ff8c72c34590cac43af55e954cd9c19d830";
+      hash = "sha256-W2u7R12hOh8PB09p85Ck/IFhqvj5JNQJTulgwLPcif0=";
     };
     meta.homepage = "https://github.com/b0o/SchemaStore.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -925,12 +925,12 @@ final: prev: {
 
   alpha-nvim = buildVimPlugin {
     pname = "alpha-nvim";
-    version = "0-unstable-2026-08-25";
+    version = "0-unstable-2026-12-03";
     src = fetchFromGitHub {
       owner = "goolord";
       repo = "alpha-nvim";
-      rev = "4ba26e41990c11620c96c0e1cff20eab65efde4a";
-      hash = "sha256-V3yRPTpaf2WgC+CZsqw8TsvgjuwY+S23EzID8dxfMjg=";
+      rev = "ca9234193c87a12e2482649d3f08f2447f76ef08";
+      hash = "sha256-NEDd5M2kaj/istwer2odo+RjT+iFBAQg6RuwVyu5Yqw=";
     };
     meta.homepage = "https://github.com/goolord/alpha-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -1513,12 +1513,12 @@ final: prev: {
 
   aw-watcher-vim = buildVimPlugin {
     pname = "aw-watcher-vim";
-    version = "0-unstable-2023-10-09";
+    version = "0-unstable-2026-12-06";
     src = fetchFromGitHub {
       owner = "ActivityWatch";
       repo = "aw-watcher-vim";
-      rev = "4ba86d05a940574000c33f280fd7f6eccc284331";
-      hash = "sha256-I7YYvQupeQxWr2HEpvba5n91+jYvJrcWZhQg+5rI908=";
+      rev = "e4dd8a333fc17e5f6971bc8510daf4e2fcc1e2dc";
+      hash = "sha256-QpIpylRN5VlQzevNib5xx5oMolBW+g5TKYo4BQXtOd4=";
     };
     meta.homepage = "https://github.com/ActivityWatch/aw-watcher-vim/";
     meta.license = unfree;
@@ -1527,12 +1527,12 @@ final: prev: {
 
   awesome-vim-colorschemes = buildVimPlugin {
     pname = "awesome-vim-colorschemes";
-    version = "0-unstable-2024-05-18";
+    version = "0-unstable-2026-11-24";
     src = fetchFromGitHub {
       owner = "rafi";
       repo = "awesome-vim-colorschemes";
-      rev = "ae5e02298c8de6a5aa98fe4d29a21874cfcc3619";
-      hash = "sha256-bZls67M42MtlOsR9M8r+VeYOwIW9ynPfvSEzAxvZWWY=";
+      rev = "5509b41a0202544a0ab207baa4e88667fb05c3fe";
+      hash = "sha256-SIBcMlLbqz1y3mjla38kuTqO0tRCFmVhXegNpblQP6o=";
     };
     meta.homepage = "https://github.com/rafi/awesome-vim-colorschemes/";
     meta.license = unfree;
@@ -1639,12 +1639,12 @@ final: prev: {
 
   base16-nvim = buildVimPlugin {
     pname = "base16-nvim";
-    version = "0-unstable-2026-11-22";
+    version = "0-unstable-2026-11-25";
     src = fetchFromGitHub {
       owner = "RRethy";
       repo = "base16-nvim";
-      rev = "4b09047007a23f77db1de9818c693556445bbaab";
-      hash = "sha256-0/Ki2obAK0jO0R54KVn/+K5dLfUqvyniPm2rpUlB59E=";
+      rev = "9c56a279357d39b8d2f07089d925ee9914572ba5";
+      hash = "sha256-3DTD38GK56bncf7rHB1KSOBjywF4i9YDU8r4mFUIKJY=";
     };
     meta.homepage = "https://github.com/RRethy/base16-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -2045,12 +2045,12 @@ final: prev: {
 
   blink-emoji-nvim = buildVimPlugin {
     pname = "blink-emoji.nvim";
-    version = "0-unstable-2026-04-11";
+    version = "0-unstable-2026-11-27";
     src = fetchFromGitHub {
       owner = "moyiz";
       repo = "blink-emoji.nvim";
-      rev = "dff709139ad5389fb55ebab026e75278a12b325a";
-      hash = "sha256-qBJ0zwkKlxZ6S6VzMusm9CCKx+EN1YOaBfdMb7xKQ5A=";
+      rev = "1ea4ef2e4699ef1a517a56a4e05ceba68c31be68";
+      hash = "sha256-8nbGHJwgUd7XM6nem4TgB5agJM7HH5+CXP+50zBAHx0=";
     };
     meta.homepage = "https://github.com/moyiz/blink-emoji.nvim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -2073,12 +2073,12 @@ final: prev: {
 
   blink-lib = buildVimPlugin {
     pname = "blink.lib";
-    version = "0-unstable-2026-09-07";
+    version = "0-unstable-2026-12-03";
     src = fetchFromGitHub {
       owner = "saghen";
       repo = "blink.lib";
-      rev = "fd9a48ebbe6ec30d5dfcc5b42c243941ccdca1aa";
-      hash = "sha256-CyDv8bRHjGKpn/qDMaplDBcqwQl73ZPkhjmvzkizF/I=";
+      rev = "e53ebc7dbb1794c97788c85c7c6100c0403ff586";
+      hash = "sha256-9gMKa2e3gI6wWfK9kJdyaGbFY5cd+VO6M0u7EBMVfDg=";
     };
     meta.homepage = "https://github.com/saghen/blink.lib/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -2897,12 +2897,12 @@ final: prev: {
 
   cmp-ctags = buildVimPlugin {
     pname = "cmp-ctags";
-    version = "0-unstable-2023-05-16";
+    version = "0-unstable-2026-11-26";
     src = fetchFromGitHub {
       owner = "delphinus";
       repo = "cmp-ctags";
-      rev = "8d9ddae9ea20c303bdc0888b663c0459b0dc72c2";
-      hash = "sha256-C3E2ChqlXxiD62jx6Jvwf/3WjlcnjN3G1GKJGehzoq4=";
+      rev = "acca0fe889f4cfa499c698e46831e2371833a9e6";
+      hash = "sha256-mMuehO/t44GmqDbtk7yKvexNXsXyxH9rq2TYAdK2y/s=";
     };
     meta.homepage = "https://github.com/delphinus/cmp-ctags/";
     meta.license = unfree;
@@ -3541,12 +3541,12 @@ final: prev: {
 
   coc-nvim = buildVimPlugin {
     pname = "coc.nvim";
-    version = "0.0.82-unstable-2026-11-19";
+    version = "0.0.82-unstable-2026-12-02";
     src = fetchFromGitHub {
       owner = "neoclide";
       repo = "coc.nvim";
-      rev = "799b7f49f0b49875c96ad97a38a4c7118c5355f5";
-      hash = "sha256-MlQMpYoIzDFLZ0Uu7/pUp2XjmQdjXrrlCTnW69evzp8=";
+      rev = "ca719187af4244e92f632480a632a76a98691024";
+      hash = "sha256-H2Tpgt4BiP1hoDI2DsDHpYqVojaSsNtLkod58HL2nTg=";
     };
     meta.homepage = "https://github.com/neoclide/coc.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4059,12 +4059,12 @@ final: prev: {
 
   conform-nvim = buildVimPlugin {
     pname = "conform.nvim";
-    version = "9.1.0-unstable-2026-08-11";
+    version = "9.1.0-unstable-2026-12-02";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "conform.nvim";
-      rev = "016802de402556da54c36bd7359b441266b01cdd";
-      hash = "sha256-7VkQLpkDak/O5tphT/EWX/rE9r0Dd2UCF5CFbl4rK+A=";
+      rev = "3b3a6a296e1bb25ae31d7f41db53be7913a3ed82";
+      hash = "sha256-7Tqr/dUVjNHrQJmQMxil1orZqtpkI0bvvtgXZPVKTUU=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/conform.nvim/";
@@ -4270,12 +4270,12 @@ final: prev: {
 
   coq_nvim = buildVimPlugin {
     pname = "coq_nvim";
-    version = "0-unstable-2026-11-19";
+    version = "0-unstable-2026-12-06";
     src = fetchFromGitHub {
       owner = "ms-jpq";
       repo = "coq_nvim";
-      rev = "595543d937d9efdf3268884d5390726e9f17dd32";
-      hash = "sha256-tM6de8zvIQWlR/8fojcLNnqAxC1oL9UXeel+7A8rKdQ=";
+      rev = "85f3522c7923eadbaba6ac33b5b8a5b8687777d9";
+      hash = "sha256-0ZGm/HPkNoGvT3G15ZcuHIHMnhY+0Lq7sBTUZgUvzhY=";
     };
     meta.homepage = "https://github.com/ms-jpq/coq_nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -4382,12 +4382,12 @@ final: prev: {
 
   csv-vim = buildVimPlugin {
     pname = "csv.vim";
-    version = "0-unstable-2026-07-30";
+    version = "0-unstable-2026-12-03";
     src = fetchFromGitHub {
       owner = "chrisbra";
       repo = "csv.vim";
-      rev = "375c1a81a4f186ce8949824f3b87ddc6727a63af";
-      hash = "sha256-9U0cCReuAK78deYxRIT6DCawTV16JdSg1xPpK+ar2+Q=";
+      rev = "2c5e9352f1130b28309800dc3bcf3cbd55c22d54";
+      hash = "sha256-bO2bBT4Amqn2c0fMXqssHaMtffU/UyO6zL0o2see3uc=";
     };
     meta.homepage = "https://github.com/chrisbra/csv.vim/";
     meta.license = getLicenseFromSpdxId "Vim";
@@ -4396,12 +4396,12 @@ final: prev: {
 
   csvview-nvim = buildVimPlugin {
     pname = "csvview.nvim";
-    version = "1.3.0-unstable-2026-10-04";
+    version = "1.3.0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "hat0uma";
       repo = "csvview.nvim";
-      rev = "f190de76d2eca0380ddcb2425cd582d740699b55";
-      hash = "sha256-ubNaYRqX2c7bT5hMHNYEJBkabD9bwIDfKNwgCyf9Bt0=";
+      rev = "41b68cfa41ba587cce9dba48c047f4ca0befa02d";
+      hash = "sha256-abDGPZi4oMg9bUNxdm497esen4E9NhAktcYUUM9z5Gk=";
     };
     meta.homepage = "https://github.com/hat0uma/csvview.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4508,12 +4508,12 @@ final: prev: {
 
   d2-vim = buildVimPlugin {
     pname = "d2-vim";
-    version = "0-unstable-2026-08-02";
+    version = "0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "d2lang";
       repo = "d2-vim";
-      rev = "a950f1a276506ac4bbc274dd65ba98b15a1d490d";
-      hash = "sha256-iAPP/Ohf3Aw8I4WmNvTtyMja48stsG4pzp8cZjcDjRg=";
+      rev = "a11827c6100d9d2f7419877433e0d49a1f27ba6d";
+      hash = "sha256-m+7Agah+jz1FqhJLW3f93BtOTBOG+1Vv0cxN+KZaCZU=";
     };
     meta.homepage = "https://github.com/d2lang/d2-vim/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -4550,12 +4550,12 @@ final: prev: {
 
   darcubox-nvim = buildVimPlugin {
     pname = "darcubox-nvim";
-    version = "0-unstable-2026-09-07";
+    version = "0-unstable-2026-11-30";
     src = fetchFromGitHub {
       owner = "Koalhack";
       repo = "darcubox-nvim";
-      rev = "0c9a23d22faac9d71cc020474dfef4e094829e4a";
-      hash = "sha256-Vh2Orx55+0HM9f/XJ0OGhgwyq5j+CcLj8IQy+32rRYo=";
+      rev = "5e43aeed4a1508f6b6087ba52fc2b0d33f68c025";
+      hash = "sha256-aWFSf4aiLQZFbtk40uwUzr6W4sVgmyRypfLWNpKtHec=";
     };
     meta.homepage = "https://github.com/Koalhack/darcubox-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4704,12 +4704,12 @@ final: prev: {
 
   ddc-source-file = buildVimPlugin {
     pname = "ddc-source-file";
-    version = "0-unstable-2026-10-31";
+    version = "0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "LumaKernel";
       repo = "ddc-source-file";
-      rev = "0da1d6168670fd0105c4cb6fc5561554930503f2";
-      hash = "sha256-i2xONLkWO98hMVrmntPFezUvVMWsZAYyolIL8bEgBbQ=";
+      rev = "6a272050a64c53e9502e5910b0a02932bcf37ad4";
+      hash = "sha256-2ITMEbx390s1iRxJs/7IyqzIfSY+IfVJ9gyq8WNPaS8=";
     };
     meta.homepage = "https://github.com/LumaKernel/ddc-source-file/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -4718,12 +4718,12 @@ final: prev: {
 
   ddc-source-lsp = buildVimPlugin {
     pname = "ddc-source-lsp";
-    version = "1.2.0-unstable-2026-10-31";
+    version = "1.2.0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "ddc-source-lsp";
-      rev = "a58e947ba780cf6a46dc353c3bea41e15dfc8777";
-      hash = "sha256-Hr3srWmgwT8uQVwi0pAv9qFiQ0FGaZh0cS3xgpfoW3k=";
+      rev = "62bdfd30f190e830430a28f926afe7d9f1dc9846";
+      hash = "sha256-6Z7Lo79bl8y/+P3e6Z3WtlMMXDqW4BhyoAUDtlCC5uo=";
     };
     meta.homepage = "https://github.com/Shougo/ddc-source-lsp/";
     meta.license = unfree;
@@ -5560,12 +5560,12 @@ final: prev: {
 
   easy-dotnet-nvim = buildVimPlugin {
     pname = "easy-dotnet.nvim";
-    version = "0-unstable-2026-11-09";
+    version = "0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "GustavEikaas";
       repo = "easy-dotnet.nvim";
-      rev = "b44a8672706c14298876330bc405271220af6aa0";
-      hash = "sha256-k6F63mJ6pMVgtjiA9/gaLqhCatXCmRNJu/EBkX/NzAU=";
+      rev = "775a0771b041a327b91bd032409d72c51964ef12";
+      hash = "sha256-AHjvzNGwuRAxmEYPSuHU8KKEb62Wdne0psoCZ8QKvXU=";
     };
     meta.homepage = "https://github.com/GustavEikaas/easy-dotnet.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -5870,11 +5870,11 @@ final: prev: {
 
   evergarden-nvim = buildVimPlugin {
     pname = "evergarden-nvim";
-    version = "0-unstable-2026-09-01";
+    version = "0-unstable-2026-11-29";
     src = fetchgit {
       url = "https://codeberg.org/evergarden/nvim";
-      rev = "c8e5e7e67a36694e5d917b7065b26b59b8cb489f";
-      hash = "sha256-uuaCtvfDu1RylyuuTcLL1XyiggocZ9ZCuOsQT1KktZQ=";
+      rev = "414f209dbaa936a7e4d2b3a7bb6f31668d9a6488";
+      hash = "sha256-TF1BLK0C1AsFmw8mnF26p9NIQU50NoCIHLohFxov76I=";
     };
     meta.homepage = "https://codeberg.org/evergarden/nvim";
     meta.license = unfree;
@@ -6879,11 +6879,11 @@ final: prev: {
 
   gitlab-vim = buildVimPlugin {
     pname = "gitlab.vim";
-    version = "1.1.0-unstable-2026-11-18";
+    version = "1.1.0-unstable-2026-12-05";
     src = fetchgit {
       url = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
-      rev = "da2296ef2cbeeb70294c6b4ac651eb5f6f061158";
-      hash = "sha256-2Tqf3K53l/RjtoQF50kdKgcndK9ZuXbPMuzWPjG/9sg=";
+      rev = "39547a091937d3184388a404cbc1642810f4f9a9";
+      hash = "sha256-TBgX1MG0d6OKsBnklkAjE4X6nMvYqRfsZcyKossHJZ8=";
     };
     meta.homepage = "https://gitlab.com/gitlab-org/editor-extensions/gitlab.vim";
     meta.license = unfree;
@@ -7101,12 +7101,12 @@ final: prev: {
 
   gruber-darker-nvim = buildVimPlugin {
     pname = "gruber-darker.nvim";
-    version = "0-unstable-2026-09-23";
+    version = "0-unstable-2026-11-29";
     src = fetchFromGitHub {
       owner = "blazkowolf";
       repo = "gruber-darker.nvim";
-      rev = "35cb97959ef01f7193c94c404c13ddb3d4346654";
-      hash = "sha256-mlezA4AMPv9fW0rHcGWBIYswPFNnob7NDX5TyC3fSCM=";
+      rev = "0514d905174b5c17cbb016fa23fbf95adf777015";
+      hash = "sha256-HqVXuHyBtN16VGuc5NvWDqtAPU723kEEDFn4DfY8eiI=";
     };
     meta.homepage = "https://github.com/blazkowolf/gruber-darker.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -7368,11 +7368,11 @@ final: prev: {
 
   hare-vim = buildVimPlugin {
     pname = "hare.vim";
-    version = "0-unstable-2026-11-06";
+    version = "0-unstable-2026-11-25";
     src = fetchgit {
       url = "https://git.sr.ht/~sircmpwn/hare.vim";
-      rev = "4000c9918b1d2169b3ad78e440811c53f49ab639";
-      hash = "sha256-LliYxzXFb+UK2Tnct0FiOrkzPUOoibyKS35nQN+hEr0=";
+      rev = "b1eefa8510c09d95a6db67f099e4480ff9cb2643";
+      hash = "sha256-KxifvKjhrKMXLSGUjwUN/5ALZn3FTpnbMxGQDmY/xrc=";
     };
     meta.homepage = "https://git.sr.ht/~sircmpwn/hare.vim";
     meta.license = unfree;
@@ -7437,12 +7437,12 @@ final: prev: {
 
   haskell-snippets-nvim = buildVimPlugin {
     pname = "haskell-snippets.nvim";
-    version = "1.5.0-unstable-2026-10-19";
+    version = "1.5.0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "mrcjkb";
       repo = "haskell-snippets.nvim";
-      rev = "c85f8e3b788b1cafcdad758c38afecf73d5cd242";
-      hash = "sha256-fkOlNqrlF4FFBi7RJTQta6mEB7k5oQY3h7tuzIHa/AA=";
+      rev = "00af8a07e755da8e42e0d9142f30e9eb927af203";
+      hash = "sha256-g9dRZG0swx78lc/n4kojtS1XtfVh6dziS2DsWaSuyUM=";
     };
     meta.homepage = "https://github.com/mrcjkb/haskell-snippets.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-2.0-only";
@@ -8181,12 +8181,12 @@ final: prev: {
 
   ipynb-nvim = buildVimPlugin {
     pname = "ipynb.nvim";
-    version = "0-unstable-2026-09-09";
+    version = "0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "ajbucci";
       repo = "ipynb.nvim";
-      rev = "9c06504b2597404eceda7da18fd68c0d55edbb4e";
-      hash = "sha256-us6+qm5mk6KmB0j8tNiUZeqpKYrtziOl4qrr9aac94c=";
+      rev = "298ac5586179280042f3d83aef755d2c014a5ce1";
+      hash = "sha256-h6gaNWi/sDEGVq52CI8iESZh45EW7o7U4AfyKnFmK3g=";
     };
     meta.homepage = "https://github.com/ajbucci/ipynb.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -8869,11 +8869,11 @@ final: prev: {
 
   leap-nvim = buildVimPlugin {
     pname = "leap.nvim";
-    version = "0-unstable-2026-11-19";
+    version = "0-unstable-2026-11-27";
     src = fetchgit {
       url = "https://codeberg.org/andyg/leap.nvim/";
-      rev = "5af48b78f6c1310ab1f61131d785387faae4cdd4";
-      hash = "sha256-nSoPykl8fgWn5XeZh4QlHo1dSHX3xkwSlqSYYwvDy24=";
+      rev = "2f71549c519d8c047b3e3fd3c42261a6981998bc";
+      hash = "sha256-kkOMaKIknpimBn2h/OI6WBbaw0xgy1t8FY+MN6d1BXY=";
     };
     meta.homepage = "https://codeberg.org/andyg/leap.nvim/";
     meta.license = unfree;
@@ -9036,12 +9036,12 @@ final: prev: {
 
   lightline-bufferline = buildVimPlugin {
     pname = "lightline-bufferline";
-    version = "0-unstable-2023-11-26";
+    version = "0-unstable-2026-11-27";
     src = fetchFromGitHub {
       owner = "mengelbrecht";
       repo = "lightline-bufferline";
-      rev = "8206632c2e399c6bbf348fa2f8de22788a960629";
-      hash = "sha256-1iHpchPd2ZVtwbx+RFspAqaqxXScuKmxatfRpqQ83tk=";
+      rev = "2d1800074c0d36c345a83ef02fcf602033568f0f";
+      hash = "sha256-W12Huhz4S5o6oOVwfZ0eCO+xBnsPlcdQq7Bbo/Vnjp4=";
     };
     meta.homepage = "https://github.com/mengelbrecht/lightline-bufferline/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -9539,12 +9539,12 @@ final: prev: {
 
   lspsaga-nvim = buildVimPlugin {
     pname = "lspsaga.nvim";
-    version = "0-unstable-2026-07-16";
+    version = "0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "nvimdev";
       repo = "lspsaga.nvim";
-      rev = "cf6fc9473bba1d332eda9887855ea29ed9b37701";
-      hash = "sha256-ggw3U/LXNCDaSmXmHWEV9coOjoDW6v0JvD5BGSvDCaM=";
+      rev = "9cb4a9dbef3d9a177b04f31bc46b7360b49bcfe3";
+      hash = "sha256-W+9j0wLpeiQf5F/k1Dm9D/ehFCMOG/K5uJKgXH4NqNo=";
     };
     meta.homepage = "https://github.com/nvimdev/lspsaga.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11304,12 +11304,12 @@ final: prev: {
 
   neoconf-nvim = buildVimPlugin {
     pname = "neoconf.nvim";
-    version = "1.4.0-unstable-2026-11-21";
+    version = "1.4.0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "neoconf.nvim";
-      rev = "ed2b0b38a2e1bc00f8140190793b68a6d5ec1817";
-      hash = "sha256-Zulbb8/3kjNLjOT1wED/eJyomo1lbrfSSwb8+PlUU4A=";
+      rev = "1d1d6ae44a4961b487d29f43aa25a4e28083cd02";
+      hash = "sha256-0+P+Y/QvUrbdmvSgswUrMapK6Oyj/MzV/5uq2FZeyoU=";
     };
     meta.homepage = "https://github.com/folke/neoconf.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -11388,12 +11388,12 @@ final: prev: {
 
   neogit = buildVimPlugin {
     pname = "neogit";
-    version = "3.0.0-unstable-2026-11-17";
+    version = "3.0.0-unstable-2026-12-07";
     src = fetchFromGitHub {
       owner = "NeogitOrg";
       repo = "neogit";
-      rev = "17929b7b0b9c05fe3dfc788fbba9881eb9c1cbec";
-      hash = "sha256-VvV86T4iYaD9iQRfTrd9MWlwBSBDkj4I10ADcNyRoN8=";
+      rev = "4d9306faffadbfc257faa7ef91c34e3a9dbdc878";
+      hash = "sha256-RyGb71WgMmWgdjI4gq7UmYhj+XbvDmYfYazwenp9hLY=";
     };
     meta.homepage = "https://github.com/NeogitOrg/neogit/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -11640,12 +11640,12 @@ final: prev: {
 
   neotest-dart = buildVimPlugin {
     pname = "neotest-dart";
-    version = "0-unstable-2026-05-03";
+    version = "0-unstable-2026-12-05";
     src = fetchFromGitHub {
       owner = "sidlatau";
       repo = "neotest-dart";
-      rev = "f10fc22a17559b3a7abb400e266db0a1201979e7";
-      hash = "sha256-QfF5hYDAExt2XSRI71Lp+34oMZrdwyexouznu1NQ+ek=";
+      rev = "5d7317b241b6e5e13a552ca9bdf06c461238528b";
+      hash = "sha256-jVq8HWEqBubWucFRMB00Mp+Y7RulMGFPisdhwYO4AYo=";
     };
     meta.homepage = "https://github.com/sidlatau/neotest-dart/";
     meta.license = unfree;
@@ -12104,12 +12104,12 @@ final: prev: {
 
   nerdcommenter = buildVimPlugin {
     pname = "nerdcommenter";
-    version = "2.7.0-unstable-2025-11-19";
+    version = "2.7.0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "preservim";
       repo = "nerdcommenter";
-      rev = "a462bbda1e26f44fb3d3eb9d9d1c6a07aa98e665";
-      hash = "sha256-WULWN/KMmT5VQ4s4bhsiUmAONZLG6slCcIHRMPnYDDE=";
+      rev = "99b7a8dfa9dbb3a227b193c8909997ce85b3dbae";
+      hash = "sha256-A6R+yUzf042T/wrxODHmdN0FEu0xwGcvAbu+1J3hg9c=";
     };
     meta.homepage = "https://github.com/preservim/nerdcommenter/";
     meta.license = getLicenseFromSpdxId "CC0-1.0";
@@ -12341,12 +12341,12 @@ final: prev: {
 
   nlsp-settings-nvim = buildVimPlugin {
     pname = "nlsp-settings.nvim";
-    version = "0-unstable-2026-11-02";
+    version = "0-unstable-2026-12-03";
     src = fetchFromGitHub {
       owner = "tamago324";
       repo = "nlsp-settings.nvim";
-      rev = "37efa8aad710cd2664108af27b48dee1b823daa6";
-      hash = "sha256-QkcO2FFsYhDXIcqBQk/loG3prA2YbOiCO/lq9A/V2og=";
+      rev = "8f6393e1b207e837c8c98a914b63f86799ba4c1a";
+      hash = "sha256-vjhx2fxNWJ7G3P6zVlxvJwCidW4pKmgIGjsoLei3kds=";
     };
     meta.homepage = "https://github.com/tamago324/nlsp-settings.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -12439,12 +12439,12 @@ final: prev: {
 
   none-ls-nvim = buildVimPlugin {
     pname = "none-ls.nvim";
-    version = "0-unstable-2026-11-23";
+    version = "0-unstable-2026-11-27";
     src = fetchFromGitHub {
       owner = "nvimtools";
       repo = "none-ls.nvim";
-      rev = "df7be04d6de5781cc5546168aedbae854987f495";
-      hash = "sha256-TXbG7lLIuDVmQPoZX4C6qArTv+2hFfX17fSL9zWMhuU=";
+      rev = "838f6f9df491bf0d3e5afc91866a052ed5d6e680";
+      hash = "sha256-ewbCo9JFEBt9ksPcPi5mKgZ79l03ZOxEAg+lPLaGGus=";
     };
     meta.homepage = "https://github.com/nvimtools/none-ls.nvim/";
     meta.license = getLicenseFromSpdxId "Unlicense";
@@ -12581,12 +12581,12 @@ final: prev: {
     pname = "nvcode-color-schemes.vim";
     version = "0-unstable-2021-07-03";
     src = fetchFromGitHub {
-      owner = "ChristianChiarulli";
+      owner = "chrisatmachine";
       repo = "nvcode-color-schemes.vim";
       rev = "3a0e624a67ecd2c7f990bc3c25a1044e85782b10";
       hash = "sha256-67PqSHuo/mkPyxUiscQs+HOkjo9NS5YlAFMAN1SRLg4=";
     };
-    meta.homepage = "https://github.com/ChristianChiarulli/nvcode-color-schemes.vim/";
+    meta.homepage = "https://github.com/chrisatmachine/nvcode-color-schemes.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
@@ -12621,15 +12621,15 @@ final: prev: {
 
   nvim-ansible = buildVimPlugin {
     pname = "nvim-ansible";
-    version = "0-unstable-2026-02-09";
+    version = "0-unstable-2026-12-02";
     src = fetchFromGitHub {
       owner = "mfussenegger";
       repo = "nvim-ansible";
-      rev = "c7f595d568b588942d4d0c37b5cd6cae3764a148";
-      hash = "sha256-Ykp610LPF0tWidHM16UqeaU8sJxcr5OXJdHkjWCYUTU=";
+      rev = "8bd3df762669ea31bc81d66f1afb1420cbaa939b";
+      hash = "sha256-/Hfzk7tRGeMplNWOM7tejEZWDjCa/xkYo777FzqRqbs=";
     };
     meta.homepage = "https://github.com/mfussenegger/nvim-ansible/";
-    meta.license = unfree;
+    meta.license = getLicenseFromSpdxId "GPL-3.0-only";
     meta.hydraPlatforms = [ ];
   };
 
@@ -12677,12 +12677,12 @@ final: prev: {
 
   nvim-bqf = buildVimPlugin {
     pname = "nvim-bqf";
-    version = "1.1.1-unstable-2026-04-02";
+    version = "1.1.1-unstable-2026-12-06";
     src = fetchFromGitHub {
       owner = "kevinhwang91";
       repo = "nvim-bqf";
-      rev = "c282a62bec6c0621a1ef5132aa3f4c9fc4dcc2c7";
-      hash = "sha256-jm6xyNel7rmyQHijP9JBBk1ZiUY7+CvCEZVO4W5R21c=";
+      rev = "7e04e5abf4312b767afb876522ab85622beaa0f8";
+      hash = "sha256-Jw4YAZKiaFl+0tMaLeL/dVh4tqefdC7/RFeyr6a4tO4=";
     };
     meta.homepage = "https://github.com/kevinhwang91/nvim-bqf/";
     meta.license = getLicenseFromSpdxId "BSD-3-Clause";
@@ -12858,11 +12858,11 @@ final: prev: {
 
   nvim-dap-disasm = buildVimPlugin {
     pname = "nvim-dap-disasm";
-    version = "0-unstable-2026-11-15";
+    version = "0-unstable-2026-12-06";
     src = fetchgit {
       url = "https://codeberg.org/Jorenar/nvim-dap-disasm";
-      rev = "44c6eb0ec369962316b3d7c35d109be66666c6c1";
-      hash = "sha256-o/hL4uPhTCbo4x+SFdA+b7Frt+7mvdIPfiAkzL2ODDw=";
+      rev = "b1a19c057e9c16921159dc68d6c0d8810c8f474c";
+      hash = "sha256-Qcxxxvf7p6v5UEhyKI9pLuS1353G4IcuvAvDp9019K4=";
     };
     meta.homepage = "https://codeberg.org/Jorenar/nvim-dap-disasm";
     meta.license = unfree;
@@ -13525,12 +13525,12 @@ final: prev: {
 
   nvim-metals = buildVimPlugin {
     pname = "nvim-metals";
-    version = "0.10.x-unstable-2026-07-02";
+    version = "0.10.x-unstable-2026-12-05";
     src = fetchFromGitHub {
       owner = "scalameta";
       repo = "nvim-metals";
-      rev = "a4b20656bf1014404dd63bf9fd5f22fcc50fee52";
-      hash = "sha256-3Vqc82HfKRKw/4LrrpamInCY5uVT6dfuENhmMie0DQ8=";
+      rev = "6b63c1c43613bcd5434cc01b0425fe0b5c02ba7f";
+      hash = "sha256-IkdumPcZgSh1vgKtkBePM7XB8u7Yk4TQkUerhL/D2hI=";
     };
     meta.homepage = "https://github.com/scalameta/nvim-metals/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -13595,12 +13595,12 @@ final: prev: {
 
   nvim-next = buildVimPlugin {
     pname = "nvim-next";
-    version = "0-unstable-2026-11-22";
+    version = "0-unstable-2026-11-23";
     src = fetchFromGitHub {
       owner = "ghostbuster91";
       repo = "nvim-next";
-      rev = "b7ee6b383cf2d8cbe316d907a374f1aabe9142ba";
-      hash = "sha256-0UFtC4CMMb7mLfaN1QxcOnk3tqYdgIGIS1nNac20Oig=";
+      rev = "fb52085fb3adaad53241a9ff84785a772219ef30";
+      hash = "sha256-MpiMcW7orSPgYrqHZiZp23jHCZF8XmpPRPrAlpoxeOE=";
     };
     meta.homepage = "https://github.com/ghostbuster91/nvim-next/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14071,12 +14071,12 @@ final: prev: {
 
   nvim-treesitter = buildVimPlugin {
     pname = "nvim-treesitter";
-    version = "0.10.0-unstable-2026-11-21";
+    version = "0.10.0-unstable-2026-12-05";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter";
-      rev = "52773f0d13a0c11d0c3ef33c14ab6ecc1c17148b";
-      hash = "sha256-30qOzooNxnslxwWZ1nNo59beAn5FVOCutBNLkvd1uzI=";
+      rev = "5cd21b87616e532f40c0dea11ec35b42e3301d17";
+      hash = "sha256-JPTnSI554BTEy/xlYHvS9Bwb1EBn4Q2foMtuLpo+RIo=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -14085,12 +14085,12 @@ final: prev: {
 
   nvim-treesitter-context = buildVimPlugin {
     pname = "nvim-treesitter-context";
-    version = "1.0.0-unstable-2026-10-09";
+    version = "1.0.0-unstable-2026-11-30";
     src = fetchFromGitHub {
       owner = "nvim-treesitter";
       repo = "nvim-treesitter-context";
-      rev = "8decd73460d26ef0a0befb745d022dd1fc2c38b8";
-      hash = "sha256-TQmvxQXqFlENw+xHOcIbf0FK/J1ZTPJEplU/fHatdWA=";
+      rev = "67f432e59ebddc2a65535b81750cb68e73d11e01";
+      hash = "sha256-lIBgWHmtrwKVXFoMhRPPGU4msaiPg4BhKlfGMkftueM=";
     };
     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-context/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14533,12 +14533,12 @@ final: prev: {
 
   octo-nvim = buildVimPlugin {
     pname = "octo.nvim";
-    version = "0-unstable-2026-11-14";
+    version = "0-unstable-2026-11-25";
     src = fetchFromGitHub {
       owner = "pwntester";
       repo = "octo.nvim";
-      rev = "0ddca04c02aab8ba18d2072f9b855f3806adad54";
-      hash = "sha256-Wd0V9xHUuzF7vU9WPJH6zx5VWJRnfDOTtohICp7mlq0=";
+      rev = "4b229445735c394ad9659ab28dc9285a26782356";
+      hash = "sha256-2gGTKfLdAT2FgWbbCKHtjwsbqBfhvVSjUfret7aYeOI=";
     };
     meta.homepage = "https://github.com/pwntester/octo.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -14897,12 +14897,12 @@ final: prev: {
 
   overseer-nvim = buildVimPlugin {
     pname = "overseer.nvim";
-    version = "2.1.0-unstable-2026-05-24";
+    version = "2.1.0-unstable-2026-12-02";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "overseer.nvim";
-      rev = "a93d9f6d6defdac4bcd6d2c8ba988650e42e0a0e";
-      hash = "sha256-eNDOUIPVbdo3jt4q+1Rw1QkGj7l0DTZu393V1xSiXi0=";
+      rev = "cee39c5d6f28285ea739c036f62a220555b09d59";
+      hash = "sha256-bYpEMQjgt6tg905wExUQY63BqJoNWGtdhOCxNKVqREc=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/overseer.nvim/";
@@ -14926,12 +14926,12 @@ final: prev: {
 
   package-info-nvim = buildVimPlugin {
     pname = "package-info.nvim";
-    version = "2.0-unstable-2026-09-02";
+    version = "2.0-unstable-2026-11-29";
     src = fetchFromGitHub {
       owner = "vuki656";
       repo = "package-info.nvim";
-      rev = "b86cf49efc3855dd94afb33304b278f6f122bf1a";
-      hash = "sha256-ajoRR1KZfRn0i/BdJTSSLudJfppYkAdVaOeojNItoa8=";
+      rev = "26cf400c8807bba44be3d904e861badf82d94f55";
+      hash = "sha256-cuQNdeSR0Y4tYeAm42i5BBjENUGT25P3+w6iiFU82j8=";
     };
     meta.homepage = "https://github.com/vuki656/package-info.nvim/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
@@ -15767,12 +15767,12 @@ final: prev: {
 
   rainbow_csv = buildVimPlugin {
     pname = "rainbow_csv";
-    version = "4.3.0-unstable-2024-07-05";
+    version = "4.3.0-unstable-2026-11-30";
     src = fetchFromGitHub {
       owner = "mechatroner";
       repo = "rainbow_csv";
-      rev = "3dbbfd7d17536aebfb80f571255548495574c32b";
-      hash = "sha256-Zf9VdRu/OF9h4AffOSAdM/Ypnla2wUp/iho3CV2YsH0=";
+      rev = "074c7eef98d29c300e08faf206105870d5b7f04b";
+      hash = "sha256-t4U4bi8dhYjEDUpJBf56JOKgGddCV74rZ6sMrqu3GW0=";
     };
     meta.homepage = "https://github.com/mechatroner/rainbow_csv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -15893,12 +15893,12 @@ final: prev: {
 
   refactoring-nvim = buildVimPlugin {
     pname = "refactoring.nvim";
-    version = "0-unstable-2026-11-21";
+    version = "0-unstable-2026-11-28";
     src = fetchFromGitHub {
       owner = "theprimeagen";
       repo = "refactoring.nvim";
-      rev = "4d70acfa9202a955a0e6210ffcdff501af08ff17";
-      hash = "sha256-dqkHb3fnuTBTw7owKSj33okjeqjslSJLHkeZyQYtVJE=";
+      rev = "179db16c5e8a7fff09065cf5780ba68798125fea";
+      hash = "sha256-+hf7+YADnIJa66mUvV8wszqcEvEGoLZKJlCbNzLpJY0=";
     };
     meta.homepage = "https://github.com/theprimeagen/refactoring.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -16019,12 +16019,12 @@ final: prev: {
 
   resession-nvim = buildVimPlugin {
     pname = "resession.nvim";
-    version = "1.2.1-unstable-2026-05-24";
+    version = "1.2.1-unstable-2026-12-02";
     src = fetchFromGitHub {
       owner = "stevearc";
       repo = "resession.nvim";
-      rev = "0983fbdd3fe938c80fb7dd33817f08f428426ac8";
-      hash = "sha256-uvKyEgd/tnRZvYS/+vR5airpgE8cFo5CqGxNWBKbMdQ=";
+      rev = "f0baa900eb1a322b6ed118e611d151ce55cb9696";
+      hash = "sha256-xIQK24GY9WSTEQ0wCkaswqjkq3P4vuG6CjMRvPPmrx4=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/stevearc/resession.nvim/";
@@ -16048,12 +16048,12 @@ final: prev: {
 
   riv-vim = buildVimPlugin {
     pname = "riv.vim";
-    version = "0-unstable-2024-03-19";
+    version = "0-unstable-2026-12-05";
     src = fetchFromGitHub {
       owner = "gu-fan";
       repo = "riv.vim";
-      rev = "ff27093faec2c9b3e3269bdc2af16ac85d6a2d6a";
-      hash = "sha256-KCwTRLvF1th6o6kjxtUc0S19Qb9yg8xr0kKG4v4n7Tc=";
+      rev = "b76a63d448a7c4cf276c8727ba340f52cd3a86e5";
+      hash = "sha256-rVjgl0FdmnUdph3l2y5jeVyTMQdY86fDSJRUcN56K1w=";
     };
     meta.homepage = "https://github.com/gu-fan/riv.vim/";
     meta.license = unfree;
@@ -17716,12 +17716,12 @@ final: prev: {
 
   telescope-frecency-nvim = buildVimPlugin {
     pname = "telescope-frecency.nvim";
-    version = "1.2.2-unstable-2026-11-18";
+    version = "1.2.2-unstable-2026-11-23";
     src = fetchFromGitHub {
       owner = "nvim-telescope";
       repo = "telescope-frecency.nvim";
-      rev = "2c145e1240fea3eed03a9d9ee99f1bbd9c52a3dd";
-      hash = "sha256-fvB9Oo/JjqZPCHNsUF5AJlfswkB32E4CL+EMd8eUCFg=";
+      rev = "2f60a09c5f56fd5a6feaee5efcbf10548f61afde";
+      hash = "sha256-+BBDdZ085x4A32qTyTiS/GwPxRVvDiT5WYWIsSYCKQo=";
     };
     meta.homepage = "https://github.com/nvim-telescope/telescope-frecency.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18306,12 +18306,12 @@ final: prev: {
 
   tinted-nvim = buildVimPlugin {
     pname = "tinted-nvim";
-    version = "1.0.0-unstable-2026-11-22";
+    version = "1.0.0-unstable-2026-11-28";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-nvim";
-      rev = "42ccfb9b1a88a5c0419231f0c9e0067379f28f34";
-      hash = "sha256-fvz/ldP5PDhT077EEttinDIo6CsD8hEx7l1WQy9AT7c=";
+      rev = "ee28e6f09e402839c129c9eea160472eab93c8f9";
+      hash = "sha256-APIelbw8tY4tRSUDxu+FqmXY+CF5OMTCh0WTSAf6Abo=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18320,12 +18320,12 @@ final: prev: {
 
   tinted-vim = buildVimPlugin {
     pname = "tinted-vim";
-    version = "01-unstable-2026-11-22";
+    version = "01-unstable-2026-11-25";
     src = fetchFromGitHub {
       owner = "tinted-theming";
       repo = "tinted-vim";
-      rev = "8f639a1cede386e061ec1488f538d46b8895f7e2";
-      hash = "sha256-mHN1cvbbTzVd/Bf0cJjmZeWkIbs0r5zlx2GakmOSxp0=";
+      rev = "17e8761922179d73bf0756b5eada76882564c051";
+      hash = "sha256-JICheOvBNS6e9y8pb/yhkbSZvlR37u1pTi+Ajfcfx6M=";
     };
     meta.homepage = "https://github.com/tinted-theming/tinted-vim/";
     meta.license = unfree;
@@ -18334,12 +18334,12 @@ final: prev: {
 
   tiny-cmdline-nvim = buildVimPlugin {
     pname = "tiny-cmdline.nvim";
-    version = "0-unstable-2026-10-25";
+    version = "0-unstable-2026-11-24";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-cmdline.nvim";
-      rev = "ac9c6557c66da6308eb523643df8778f3cbe652f";
-      hash = "sha256-tqbpwW1zgGDpvNnrI0JqD1Suis/UU/tSw60sv01Q8Uc=";
+      rev = "b6bb66ee46421b7965cbc961c9fae89310a87bd1";
+      hash = "sha256-rpg6XBXe5YaoluqRQGFMCHB2Rlb7s3FvB8M5JJPc7/g=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-cmdline.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18390,12 +18390,12 @@ final: prev: {
 
   tiny-inline-diagnostic-nvim = buildVimPlugin {
     pname = "tiny-inline-diagnostic.nvim";
-    version = "0-unstable-2026-10-08";
+    version = "0-unstable-2026-11-25";
     src = fetchFromGitHub {
       owner = "rachartier";
       repo = "tiny-inline-diagnostic.nvim";
-      rev = "46ae9b3c8f3039e96ff4497d190ad0aee091f30d";
-      hash = "sha256-SRverbbR2b7hhMDa0KCfumNcHP/ZAH/KgQ1KyNSS2EM=";
+      rev = "6e8ced487784ddc1e2dabf58a379b3d84b333b16";
+      hash = "sha256-c1EMkGk5jYh6WHhkzzm9w3Ebh4EEE4YxjZNDF9TxdJg=";
     };
     meta.homepage = "https://github.com/rachartier/tiny-inline-diagnostic.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18446,12 +18446,12 @@ final: prev: {
 
   tmux-nvim = buildVimPlugin {
     pname = "tmux.nvim";
-    version = "0-unstable-2026-10-24";
+    version = "0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "aserowy";
       repo = "tmux.nvim";
-      rev = "5971292e1322c1ae1c305bd6df58e6d1bf7527bb";
-      hash = "sha256-jXnVB1cd0QjcUHA61c8DFSll1sIaYFLRDAHONa9L9EE=";
+      rev = "ee875d76f2c06fa36ace1d0bc5fba470ccad80a0";
+      hash = "sha256-+vlLyRY/Sjx0wxBG86YaH+msiVuXLDDO9WSkjWgPKr4=";
     };
     meta.homepage = "https://github.com/aserowy/tmux.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -18545,12 +18545,12 @@ final: prev: {
 
   tokyonight-nvim = buildVimPlugin {
     pname = "tokyonight.nvim";
-    version = "4.14.1-unstable-2026-03-24";
+    version = "4.14.1-unstable-2026-11-29";
     src = fetchFromGitHub {
       owner = "folke";
       repo = "tokyonight.nvim";
-      rev = "cdc07ac78467a233fd62c493de29a17e0cf2b2b6";
-      hash = "sha256-a9iRWue7DB7s/wNdxqqB51Jya5P9X6sDftqhdmKggU0=";
+      rev = "d8e9ca64c0b8e574051f14bf1486ecd12b81de89";
+      hash = "sha256-St4visVKXjDxXBapCa8c+TomBbQps4EtkO3mDTyBUK0=";
     };
     meta.homepage = "https://github.com/folke/tokyonight.nvim/";
     meta.license = getLicenseFromSpdxId "Apache-2.0";
@@ -18644,12 +18644,12 @@ final: prev: {
 
   treewalker-nvim = buildVimPlugin {
     pname = "treewalker.nvim";
-    version = "0-unstable-2026-11-05";
+    version = "0-unstable-2026-11-25";
     src = fetchFromGitHub {
       owner = "aaronik";
       repo = "treewalker.nvim";
-      rev = "9478b86c315d90a24154465c3fa8c6a3596f9d42";
-      hash = "sha256-pb1A2rvawNExpxdIzpE1Vd2mYB1VEalS2pPtIUSkYzI=";
+      rev = "ed8c5ec9a8bb04f761b41cf4a88ac6606d5153cc";
+      hash = "sha256-hYORuDiROUNdSdEQQvFAa/dtlnXsU2EuaXONzebsm4Y=";
     };
     meta.homepage = "https://github.com/aaronik/treewalker.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -19248,12 +19248,12 @@ final: prev: {
 
   vifm-vim = buildVimPlugin {
     pname = "vifm.vim";
-    version = "0.14-unstable-2026-11-10";
+    version = "0.14-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "vifm";
       repo = "vifm.vim";
-      rev = "058815a0b9ade5fb6398637629a77c16c20675ce";
-      hash = "sha256-FbPYE1c4WFlRHNC7lcD1z4M7tEMrykOqyaCW1qg/wo4=";
+      rev = "0ed319b6b9ae360417eb057f3d3fa23dbd23a523";
+      hash = "sha256-Sal3501newe9PcuoMqo0XoRfpQzUeaO8Bf6YenPmNoA=";
     };
     meta.homepage = "https://github.com/vifm/vifm.vim/";
     meta.license = unfree;
@@ -19822,12 +19822,12 @@ final: prev: {
 
   vim-argwrap = buildVimPlugin {
     pname = "vim-argwrap";
-    version = "0-unstable-2025-11-04";
+    version = "24.1.15.0-unstable-2025-02-16";
     src = fetchFromGitHub {
       owner = "FooSoft";
       repo = "vim-argwrap";
-      rev = "03615d1eed248408567bc8fa6a5a8c94ef3cd170";
-      hash = "sha256-x0ebHFe8R0IEHJ7lTA1H/wcm+qW02J1aGy7RBGfazd8=";
+      rev = "663707b64000857d03690ec935bf885341fc93d9";
+      hash = "sha256-fjbhX/vTVyWfA4s8aAd6R1hN8luxjpJq3X1VcAsfyYs=";
     };
     meta.homepage = "https://github.com/FooSoft/vim-argwrap/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -20676,12 +20676,12 @@ final: prev: {
 
   vim-dadbod-ui = buildVimPlugin {
     pname = "vim-dadbod-ui";
-    version = "0-unstable-2026-06-19";
+    version = "0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "kristijanhusak";
       repo = "vim-dadbod-ui";
-      rev = "afd07819d8efcefc3317205b855ad4e3513b0011";
-      hash = "sha256-jyNaKXUM0uWsZO4G0y09hgfq5Ned9bFSjahL/T/V7Fs=";
+      rev = "0295f0360f9f6eace055a4897e1b288ac1a6722d";
+      hash = "sha256-givvTCRv/t5dn+ZihmnQMgxC6pgzN5zbaKhnDxt/cyE=";
     };
     meta.homepage = "https://github.com/kristijanhusak/vim-dadbod-ui/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -20774,12 +20774,12 @@ final: prev: {
 
   vim-dirvish = buildVimPlugin {
     pname = "vim-dirvish";
-    version = "1.0-unstable-2026-07-05";
+    version = "1.0-unstable-2026-11-24";
     src = fetchFromGitHub {
       owner = "justinmk";
       repo = "vim-dirvish";
-      rev = "4cbf39ce024c57f700c4d5502cc172ea91d69360";
-      hash = "sha256-w2sdZLTh8kk0M6NuZ1a4MYpr+tNi9LQwbTiJXeoXiUs=";
+      rev = "a92cb792b0246e757c5c1e86acee054d670a206d";
+      hash = "sha256-3toIF/acOD2ZSdKLpqtAV6/ewpiBcgQg45HT+TjVRec=";
     };
     meta.homepage = "https://github.com/justinmk/vim-dirvish/";
     meta.license = unfree;
@@ -21264,12 +21264,12 @@ final: prev: {
 
   vim-floaterm = buildVimPlugin {
     pname = "vim-floaterm";
-    version = "0-unstable-2026-11-13";
+    version = "0-unstable-2026-11-28";
     src = fetchFromGitHub {
       owner = "voldikss";
       repo = "vim-floaterm";
-      rev = "c74c5cd791befcd1000cbee35f07d45b912908e3";
-      hash = "sha256-0xPgEKT5i9ZmV4+Qa8crxPoS+egW5rNgF3iIae9xwcY=";
+      rev = "a5eceb4b74284853c9ca6845e83cd81b7c441d06";
+      hash = "sha256-GE+57kab3XV88Y/NEqdKGoyThpEoXnZozaP7SbzMTkA=";
     };
     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -21348,12 +21348,12 @@ final: prev: {
 
   vim-fubitive = buildVimPlugin {
     pname = "vim-fubitive";
-    version = "0-unstable-2023-08-16";
+    version = "0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "tommcdo";
       repo = "vim-fubitive";
-      rev = "c85ca8fa2098aa05e816f5d0839a0dad6bfcca5a";
-      hash = "sha256-VxLhfsh+VN3DvlSTvc7s0FcGkUpH/JqmKQ947MnnI+Y=";
+      rev = "a4c6e3130485c4ba983fba5f82b5164de35f61d7";
+      hash = "sha256-ux/8c+iQIbZbOJPJxwKAzBTJOP0FyH9gBtSp3sUSuog=";
     };
     meta.homepage = "https://github.com/tommcdo/vim-fubitive/";
     meta.license = unfree;
@@ -22610,12 +22610,12 @@ final: prev: {
 
   vim-lsp = buildVimPlugin {
     pname = "vim-lsp";
-    version = "0.1.4-unstable-2026-10-15";
+    version = "0.1.4-unstable-2026-11-28";
     src = fetchFromGitHub {
       owner = "prabirshrestha";
       repo = "vim-lsp";
-      rev = "977e704cdbbbbc89a54f8f226d3468b0aa0405c9";
-      hash = "sha256-cOsDjV3g8Qa3wrPS61hyVbNYk8I+GMZX5u64mFMzBBY=";
+      rev = "faded7c4f3715556864db4d52c95696eaa88d07f";
+      hash = "sha256-WDTgG9i1j4k1YBnuwg+qC1FoEWH6b51QTQ0IMET/l4o=";
     };
     meta.homepage = "https://github.com/prabirshrestha/vim-lsp/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -22652,12 +22652,12 @@ final: prev: {
 
   vim-lsp-settings = buildVimPlugin {
     pname = "vim-lsp-settings";
-    version = "0.0.1-unstable-2026-11-05";
+    version = "0.0.1-unstable-2026-11-23";
     src = fetchFromGitHub {
       owner = "mattn";
       repo = "vim-lsp-settings";
-      rev = "b3afe6c01f09215a7b0856ab370fbbabd03f900b";
-      hash = "sha256-/NA7IV4glNcJi3/rC4R4VIE7BQpBJQhUlYgDaWngtas=";
+      rev = "12c4f278d870006fc71b3e388120aa79be9973a0";
+      hash = "sha256-ted0X+XG8T5bM37wxMujyuseK4ZTCsl3XEkQmf1mouo=";
     };
     meta.homepage = "https://github.com/mattn/vim-lsp-settings/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -23324,12 +23324,12 @@ final: prev: {
 
   vim-oscyank = buildVimPlugin {
     pname = "vim-oscyank";
-    version = "2.0.0-unstable-2025-04-11";
+    version = "2.0.0-unstable-2026-12-05";
     src = fetchFromGitHub {
       owner = "ojroques";
       repo = "vim-oscyank";
-      rev = "d67d76b2f19b868b70a1cf33a779d71dc092cb30";
-      hash = "sha256-MicPNz+zUrWF87h7vj5junmYsriOl3Kyqxgh/8Mz6cg=";
+      rev = "30eca71137f83af67f4030dd89caab716df0a2ed";
+      hash = "sha256-cRAKXeVkApidfOkR4SNqdXyJbBIgTWMV2SDR2ZEVpgg=";
     };
     meta.homepage = "https://github.com/ojroques/vim-oscyank/";
     meta.license = getLicenseFromSpdxId "BSD-2-Clause";
@@ -24457,12 +24457,12 @@ final: prev: {
 
   vim-spirv = buildVimPlugin {
     pname = "vim-spirv";
-    version = "0.5.2-unstable-2026-11-21";
+    version = "0.5.2-unstable-2026-12-05";
     src = fetchFromGitHub {
       owner = "kbenzie";
       repo = "vim-spirv";
-      rev = "adf1a4c84257ec9d13ba15d28aa8df7fd63bd0dc";
-      hash = "sha256-mkvcQ3sCoQPhnFJGTN1aVSfzkfVP3vw/w/OcKkvtWZI=";
+      rev = "5fea13089a8dca27cb615119630b5eedc5717132";
+      hash = "sha256-Q6CwEvn6E5PeQskmPkeRXkPeDdF7DBOmYle0FLM+L1E=";
     };
     meta.homepage = "https://github.com/kbenzie/vim-spirv/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -25646,12 +25646,12 @@ final: prev: {
 
   vimproc-vim = buildVimPlugin {
     pname = "vimproc.vim";
-    version = "10.0-unstable-2026-10-31";
+    version = "10.0-unstable-2026-12-01";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "vimproc.vim";
-      rev = "480e04abe2c9359c055c82c78c42a961c087b858";
-      hash = "sha256-+jXCJnIXMEbWJOEN06IfiXKdwJO5CI+jBhs8uVv5UIc=";
+      rev = "945ec5d5604bfa5459f53dbb307382d861bdc55c";
+      hash = "sha256-XJr8sOV1s83iZ9CeTi8lngxREAtBlc71317gWxIeLPI=";
     };
     meta.homepage = "https://github.com/Shougo/vimproc.vim/";
     meta.license = unfree;
@@ -25688,12 +25688,12 @@ final: prev: {
 
   vimspector = buildVimPlugin {
     pname = "vimspector";
-    version = "8968291813-unstable-2026-07-03";
+    version = "8968291813-unstable-2026-12-05";
     src = fetchFromGitHub {
       owner = "puremourning";
       repo = "vimspector";
-      rev = "34099d18d8957bb3db5f396c8ca993ffb246a437";
-      hash = "sha256-ByYDS33zvVc97qD8g52+3VbPPWnaoUK7/Ou2Ai4X1M8=";
+      rev = "66bb71d563256949fa2f758b53d2da440bf60156";
+      hash = "sha256-DRgJaDVFfd7s9uYCNwd36lW8lXHihxFi1W+wFF0DDpw=";
       fetchSubmodules = true;
     };
     meta.homepage = "https://github.com/puremourning/vimspector/";
@@ -25871,12 +25871,12 @@ final: prev: {
 
   vscode-nvim = buildVimPlugin {
     pname = "vscode.nvim";
-    version = "0-unstable-2026-09-03";
+    version = "0-unstable-2026-12-03";
     src = fetchFromGitHub {
       owner = "Mofiqul";
       repo = "vscode.nvim";
-      rev = "6439ed89d0e10193f07e92268a321d7c6f6e93ee";
-      hash = "sha256-OyvagYfyoC5HErskF6L2OKhOr+DJloW3OfgmXuDgbrE=";
+      rev = "a2aee499c7276228956eee6313b60639ea37a741";
+      hash = "sha256-ng5xflEZ9K0TvDHqudk72o2nsRRqxEqiwZA6a84k0GI=";
     };
     meta.homepage = "https://github.com/Mofiqul/vscode.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
@@ -26223,12 +26223,12 @@ final: prev: {
     pname = "xeno.nvim";
     version = "1.1.1";
     src = fetchFromGitHub {
-      owner = "kyzabuilds";
+      owner = "kyza-builds";
       repo = "xeno.nvim";
       tag = "xeno@1.1.1";
       hash = "sha256-HQ0/zAJK5ZWp9Z4KpxZeLuiWKVdSwh5y0xqz6kVn+aY=";
     };
-    meta.homepage = "https://github.com/kyzabuilds/xeno.nvim/";
+    meta.homepage = "https://github.com/kyza-builds/xeno.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
@@ -26586,12 +26586,12 @@ final: prev: {
 
   zotcite = buildVimPlugin {
     pname = "zotcite";
-    version = "0.7-unstable-2026-10-04";
+    version = "0.7-unstable-2026-12-06";
     src = fetchFromGitHub {
       owner = "jalvesaq";
       repo = "zotcite";
-      rev = "f57a5ebc67bd7768da1abd5ba270ec7426b32c6a";
-      hash = "sha256-pK+sVsJU0ogMTRQjsFsdcTaDtemA0PwQYiB8NH0v8Ck=";
+      rev = "25ccac0c1c920f120150f46daf717be2736349a5";
+      hash = "sha256-VSCQLXDaYhXqCD75Fssytc5oi91vEv/adBFuJPTbzjc=";
     };
     meta.homepage = "https://github.com/jalvesaq/zotcite/";
     meta.license = getLicenseFromSpdxId "GPL-3.0-only";
