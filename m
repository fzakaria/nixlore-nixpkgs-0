From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] jupyterlite-app: init at 0.8.8
Date: Sat, 05 Dec 2026 10:00:55 +0000
Message-ID: <597870.patch.4272257b893f@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/4272257b893f3e46baaad037a0824872d404940f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../ju/jupyterlite-app/missing-hashes.json    | 16 ++++++
 pkgs/by-name/ju/jupyterlite-app/package.nix   | 51 +++++++++++++++++++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ju/jupyterlite-app/missing-hashes.json
 create mode 100644 pkgs/by-name/ju/jupyterlite-app/package.nix

diff --git a/pkgs/by-name/ju/jupyterlite-app/missing-hashes.json b/pkgs/by-name/ju/jupyterlite-app/missing-hashes.json
new file mode 100644
index 000000000000..edd17b4bb052
--- /dev/null
+++ b/pkgs/by-name/ju/jupyterlite-app/missing-hashes.json
@@ -0,0 +1,16 @@
+{
+  "@rspack/binding-darwin-arm64@npm:2.3.6": "161e76e1051558e1d0898c04a94d1bdc26a4b8c7b732bee040750cbe23727d5cf93d5d44e540ea508f8226e3b1e6c9ca58b9033f779ed420d3a26d5a829de431",
+  "@rspack/binding-darwin-x64@npm:2.3.6": "bb4db212eee9ab133e94b3de08f5a2d415d8c89ed49527e5edb57e062f390f8594f865828310ceb241f492c89e90504e5c314e1517b34ccfebc4f697d1a53dba",
+  "@rspack/binding-linux-arm64-gnu@npm:2.3.6": "e63c8db0557856798b310ddbd9208b131df95935b72e883632e1215c7c3028c0ef61616340c89e29594307fd80b39651a5fd8e95be69143284eead67c153e2cf",
+  "@rspack/binding-linux-arm64-musl@npm:2.3.6": "f937dff8a5480e2ff33008cb344910f8bf6b0ce0917f4c1e6f0428d86c96a5518a15c36b135842caa042ee3840974b496100fda4db643aa987eb62c31de2f569",
+  "@rspack/binding-linux-ppc64-gnu@npm:2.3.6": "76b4b17bec13ffd09ebb134de65292b047f44fcadbdf4d67fc5c203ed42f17a475bc111b3c1c68af015b5d4b6b94af99f72696eada4fb96df1af0d367028ca30",
+  "@rspack/binding-linux-riscv64-gnu@npm:2.3.6": "bae6ce1fc01d2728254e19ebb828def40874c75b01c32e1821ea615aeda4e3cbd9bc5f353dded9102ffa1a02d3d242078eec28f49e6046d38021a6a5c466b14e",
+  "@rspack/binding-linux-riscv64-musl@npm:2.3.6": "447950ba7e7d85186a6c58673daf2c27431cbffe99b57609f6962f345e8fe3ae631bfc79ab24127cc4053f73ce02ffbb58f3a942849e2574262757cb005a8a5e",
+  "@rspack/binding-linux-s390x-gnu@npm:2.3.6": "c038f4f533e0d6948741ec03ee325273b6387e91021ee7be980c45e31ef12ddad79ed234c30f99201dd93f435e76730f8eb9ff7ba795eb3766ecbcee3b405181",
+  "@rspack/binding-linux-x64-gnu@npm:2.3.6": "7e7fdae23c85b16591c7e979e45f6694157e42c5b5871f598074cd0113d887fb5bba1e7e5822440eca956c3cbf5301868e9746132c33d5d1e161a023c9625dcf",
+  "@rspack/binding-linux-x64-musl@npm:2.3.6": "4976d641fd72df37aa58a35f6dca9775a8ef84371052eba24cf4eed2ca9422668feb757754cad7bd13fb8c554c5a618c9c2ca5b3c5ee9cc5fa399eb30c306a0f",
+  "@rspack/binding-wasm32-wasi@npm:2.3.6": "1688a8219bb2da4f22bcdbabc4691448becf20e3a50f2c559ed7cccddaf29c249e16f5d05cee4eb81eaff9e2a95ca4c5396d9d946070ca9bdc3b1372fc79dd3a",
+  "@rspack/binding-win32-arm64-msvc@npm:2.3.6": "70722bd6b988e0dcdb9a4f70b2d0b3d3fed5ec57f359fbe12bd4671b5dcd28a65aa28e1ca6fd64e7c121ad8997e2f9e349711b6e0f441ce0da9e91fc279c3faf",
+  "@rspack/binding-win32-ia32-msvc@npm:2.3.6": "b2cb7693f773b543e743cea299f16b588cfbedafe6bd9e0bde3fd56b088f8ad99372d581de09e72dd4737b75507af9a90bb1583e17158d0974893c9e3e7a3427",
+  "@rspack/binding-win32-x64-msvc@npm:2.3.6": "6be4d7ad918ce226ca5c6d1c299d3445799afec3a9ef876fd6fd605dba0078bae1e704e48a1a4c0bcab39f0c88e3a1d75bd5df6e22b9e49efb026f85032b6369"
+}
diff --git a/pkgs/by-name/ju/jupyterlite-app/package.nix b/pkgs/by-name/ju/jupyterlite-app/package.nix
new file mode 100644
index 000000000000..3946a57bd8a1
--- /dev/null
+++ b/pkgs/by-name/ju/jupyterlite-app/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  yarn-berry_3,
+  nodejs,
+  python3,
+  writableTmpDirAsHomeHook,
+  jupyterlite,
+}:
+let
+  yarn-berry = yarn-berry_3;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jupyterlite-app";
+  inherit (jupyterlite) src version;
+
+  missingHashes = ./missing-hashes.json;
+
+  offlineCache = yarn-berry.fetchYarnBerryDeps {
+    inherit (finalAttrs) src missingHashes;
+    hash = "sha256-3mTP/VXPGQ9K4ONGN5aeFx4Tq4oanaJT30FYxD+belc=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    python3
+    python3.pkgs.jupyter-builder # jlpm
+    writableTmpDirAsHomeHook
+    yarn-berry
+    yarn-berry.yarnBerryConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn build:prod
+    pushd app
+    yarn pack --out "jupyterlite-app-${finalAttrs.version}.tgz"
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/jupyter/lite
+    cp "app/jupyterlite-app-${finalAttrs.version}.tgz" $out/share/jupyter/lite/
+
+    runHook postInstall
+  '';
+})
