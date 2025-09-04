From: "LightQuantum" <self@lightquantum.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] concourse: init at 7.14.1
Date: Thu, 04 Sep 2025 04:55:36 +0000
Message-ID: <440052.patch.779c0cf0ab89@nixpkgs.nixlore.dev>
In-Reply-To: <440052@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052/commits/779c0cf0ab892efe49b9117ed73c6b8510a58094
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concourse/elm-srcs.nix        | 157 ++++++++++++++++
 pkgs/by-name/co/concourse/missing-hashes.json |  11 ++
 pkgs/by-name/co/concourse/package.nix         | 173 ++++++++++++++++++
 pkgs/by-name/co/concourse/registry.dat        | Bin 0 -> 900 bytes
 4 files changed, 341 insertions(+)
 create mode 100644 pkgs/by-name/co/concourse/elm-srcs.nix
 create mode 100644 pkgs/by-name/co/concourse/missing-hashes.json
 create mode 100644 pkgs/by-name/co/concourse/package.nix
 create mode 100644 pkgs/by-name/co/concourse/registry.dat

diff --git a/pkgs/by-name/co/concourse/elm-srcs.nix b/pkgs/by-name/co/concourse/elm-srcs.nix
new file mode 100644
index 000000000000..b0592e805d63
--- /dev/null
+++ b/pkgs/by-name/co/concourse/elm-srcs.nix
@@ -0,0 +1,157 @@
+{
+
+  "NoRedInk/elm-simple-fuzzy" = {
+    sha256 = "17nzrwaax86db0fg6sdiqzsrkmsczdi9q3xmp7i7yinin42b52dq";
+    version = "1.0.3";
+  };
+
+  "elm-community/graph" = {
+    sha256 = "1rwsq2126q0rb4vmy95ajxfm3m063d6lw0p90d510nzcrbm9bxbc";
+    version = "6.0.0";
+  };
+
+  "elm-community/json-extra" = {
+    sha256 = "10phb49jhfb2764zni5aivz59a06mjbggxlpqqza2iwn212h6m6j";
+    version = "4.3.0";
+  };
+
+  "elm-community/list-extra" = {
+    sha256 = "02grd0p5hc2gvdy4n723d1s28pm1grn95jrzic6jcgb26qh16vcc";
+    version = "8.7.0";
+  };
+
+  "elm-community/maybe-extra" = {
+    sha256 = "185jy9jxx3bqf0xl3rmdxfqqmxzcr084llf32glr6hgl5agshywk";
+    version = "5.3.0";
+  };
+
+  "elm-explorations/benchmark" = {
+    sha256 = "1pw199iz8597a66h77f1wqwvd725ccq2qmdb9yglsm630hwnbadl";
+    version = "1.0.2";
+  };
+
+  "elm/browser" = {
+    sha256 = "0nagb9ajacxbbg985r4k9h0jadqpp0gp84nm94kcgbr5sf8i9x13";
+    version = "1.0.2";
+  };
+
+  "elm/core" = {
+    sha256 = "19w0iisdd66ywjayyga4kv2p1v9rxzqjaxhckp8ni6n8i0fb2dvf";
+    version = "1.0.5";
+  };
+
+  "elm/html" = {
+    sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
+    version = "1.0.0";
+  };
+
+  "elm/http" = {
+    sha256 = "1igmm89ialzrjib1j8xagkxalq1x2gj4l0hfxcd66mpwmvg7psl8";
+    version = "1.0.0";
+  };
+
+  "elm/json" = {
+    sha256 = "0kjwrz195z84kwywaxhhlnpl3p251qlbm5iz6byd6jky2crmyqyh";
+    version = "1.1.3";
+  };
+
+  "elm/parser" = {
+    sha256 = "0a3cxrvbm7mwg9ykynhp7vjid58zsw03r63qxipxp3z09qks7512";
+    version = "1.1.0";
+  };
+
+  "elm/svg" = {
+    sha256 = "1cwcj73p61q45wqwgqvrvz3aypjyy3fw732xyxdyj6s256hwkn0k";
+    version = "1.0.1";
+  };
+
+  "elm/time" = {
+    sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
+    version = "1.0.0";
+  };
+
+  "elm/url" = {
+    sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
+    version = "1.0.0";
+  };
+
+  "krisajenkins/remotedata" = {
+    sha256 = "0sjrgpsy4aci0h6qndqx70cnfd065hlkh1rxk0lc93z22sdj4knl";
+    version = "5.0.0";
+  };
+
+  "matthewsj/elm-ordering" = {
+    sha256 = "1lwd442p7jm5qbr3harmxmfxs3xhmdm72azyy2w37qahmzs917qa";
+    version = "2.0.0";
+  };
+
+  "ryan-haskell/date-format" = {
+    sha256 = "18r9h72h3i507snjf5aw099s2ymv2qsr3x3ibnsmap407s98355y";
+    version = "1.0.0";
+  };
+
+  "truqu/elm-base64" = {
+    sha256 = "12w68b4idbs2vn0gm0lj354pm745jb7n0fj69408mpvh5r1z4m1b";
+    version = "2.0.4";
+  };
+
+  "vito/elm-ansi" = {
+    sha256 = "0991xp852n08xdhqc4sks8f0ryriv0mfx4xmmjsjl77a7s50yin3";
+    version = "11.0.0";
+  };
+
+  "BrianHicks/elm-trend" = {
+    sha256 = "05vc6rj9x9ik177r9397f8g3nk8hpl51viikm3pg1ddpl5frx1hr";
+    version = "2.1.3";
+  };
+
+  "avh4/elm-fifo" = {
+    sha256 = "1ka0iz2psr75h4qz7hh5z1prclah1nais9aaycaxapfd7inqmrrc";
+    version = "1.0.4";
+  };
+
+  "elm-community/intdict" = {
+    sha256 = "09i1fk63gp6sr6kc6ccs8g0kxvqhw5czghi9cl8flizanrgcmva1";
+    version = "3.0.0";
+  };
+
+  "elm/bytes" = {
+    sha256 = "02ywbf52akvxclpxwj9n04jydajcbsbcbsnjs53yjc5lwck3abwj";
+    version = "1.0.8";
+  };
+
+  "elm/random" = {
+    sha256 = "138n2455wdjwa657w6sjq18wx2r0k60ibpc4frhbqr50sncxrfdl";
+    version = "1.0.0";
+  };
+
+  "elm/regex" = {
+    sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
+    version = "1.0.0";
+  };
+
+  "elm/virtual-dom" = {
+    sha256 = "1yvb8px2z62xd578ag2q0r5hd1vkz9y7dfkx05355iiy1d7jwq4v";
+    version = "1.0.3";
+  };
+
+  "mdgriffith/style-elements" = {
+    sha256 = "01c9qdixydg1irwlmccx1m874j320ik4yddjkx3dsmk5pbbf2kdf";
+    version = "5.0.2";
+  };
+
+  "robinheghan/murmur3" = {
+    sha256 = "15asmgr2zqh7rkywrg5647rpdqkpzxk02v5qc6ndj60jza3gsmjk";
+    version = "1.0.0";
+  };
+
+  "rtfeldman/elm-iso8601-date-strings" = {
+    sha256 = "1ah491kgyicgvy1c9myylqvhzb7ya9kgmn0hcsv23ymvqgaf6b1a";
+    version = "1.1.4";
+  };
+
+  "elm-explorations/test" = {
+    sha256 = "10k8ja78zrvkmjx96l99lmngk1d9ix0m1n2rai9x0nw47i4vx8gh";
+    version = "2.2.0";
+  };
+}
diff --git a/pkgs/by-name/co/concourse/missing-hashes.json b/pkgs/by-name/co/concourse/missing-hashes.json
new file mode 100644
index 000000000000..12f73a6cf6fb
--- /dev/null
+++ b/pkgs/by-name/co/concourse/missing-hashes.json
@@ -0,0 +1,11 @@
+{
+  "@avh4/elm-format-darwin-arm64@npm:0.8.8-1": "5278f490f85791fb7fadf9cb31a31be6ff7e17b419f4ffe6749419e39c097777beef7b51ecc4e1eb11a900a6b961270dd7fcabfb1fb45fe3613755c7dfa8c1d7",
+  "@avh4/elm-format-darwin-x64@npm:0.8.8-1": "ce886c73f17bc8253bc9e07857d3434aef987348f82d4cc84f1af511d8248190e3bcf7c5e6d65027ce82db90f2700fb176d83af4a2fb4c8a22a064c9ee3c9ffb",
+  "@avh4/elm-format-linux-arm64@npm:0.8.8-1": "300b3871921443ff06d7449856e453c439689c1295533aaee0c54368270188e57005b4072fb5ad1a06e0aeee2a7c2f15650ac26af10a5e16ae729eab1c66df8d",
+  "@avh4/elm-format-linux-x64@npm:0.8.8-1": "e18fcc51aa8e0dd9811c2174ae0de8d04f18052ce36363cf30578be07bf3b3ccd15d12dfde52dd45bdefba6f976c3c8bd7695141684ebe699345bb178fe1ce43",
+  "@avh4/elm-format-win32-x64@npm:0.8.8-1": "a408c395466769a8f66ca616868bf38d1dd585864f6f5eede832f3fdee2acfc7b1ed1fb766c91c5ac5ac53084306466ff718e2629ee5baa55d2cc78eb18d9942",
+  "@elm_binaries/darwin_arm64@npm:0.19.1-0": "682dceff8cd847e4b3ee0d79916793d791bf1f7cbe18dafbccd8385ed871c0fabc574f1bdcfe729d91d113e4b69d0e508c27e96d47ca9ab7d320bf5afd0bbd3a",
+  "@elm_binaries/darwin_x64@npm:0.19.1-0": "9cdd0d270854d4525111a9628e36cb5d19bc8c2a0f2e690ed5298417c58ed7f5e6a8be55cf0747c2db787ba0e67b5e4242baeed65ebdabad9f79923427be4037",
+  "@elm_binaries/linux_x64@npm:0.19.1-0": "d9d3322ae7bfe69e77a984cd2b3d85ac98d88eae1776e0b713a2a297d9eded58d6ac6eebbce9d8a68863cdda575943bebea2f295e316d02de15fe0985c5c5c6a",
+  "@elm_binaries/win32_x64@npm:0.19.1-0": "ac4c31a76b1efbd0c37737698b0733642331b05cd197d1cb767253195cc2dc8c698f8e977bab9fc033cd6e1862df64791470c336811e3b179fa9833254fb798e"
+}
diff --git a/pkgs/by-name/co/concourse/package.nix b/pkgs/by-name/co/concourse/package.nix
new file mode 100644
index 000000000000..cbc150d87448
--- /dev/null
+++ b/pkgs/by-name/co/concourse/package.nix
@@ -0,0 +1,173 @@
+{
+  nodejs,
+  elmPackages,
+  yarn-berry_4,
+  buildGo125Module,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  writeScript,
+  writeShellScript,
+  nix-update,
+  elm2nix,
+  nixfmt,
+  nixosTests,
+  glibc,
+  cni-plugins,
+}:
+
+let
+  version = "7.14.1";
+
+  yarn-berry = yarn-berry_4;
+  buildGoModule = buildGo125Module;
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "concourse";
+    rev = "v${version}";
+    hash = "sha256-Q+j41QhhibyE+a7iOgMKm2SeXhNV8ek97P014Wje9NQ=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "concourse";
+  meta = with lib; {
+    homepage = "https://concourse-ci.org";
+    description = "A container-based automation system written in Go.";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      lenianiva
+      lightquantum
+    ];
+  };
+  inherit version src;
+
+  webui = stdenv.mkDerivation (finalAttrs: {
+    pname = "concourse-webui";
+    inherit version src;
+
+    nativeBuildInputs = [
+      nodejs
+      yarn-berry
+      yarn-berry.yarnBerryConfigHook
+    ];
+
+    env = {
+      PUPPETEER_SKIP_DOWNLOAD = "true";
+    };
+
+    missingHashes = ./missing-hashes.json;
+    offlineCache = yarn-berry.fetchYarnBerryDeps {
+      inherit (finalAttrs) src missingHashes;
+      hash = "sha256-vVfLdJSXfYlWiLXKJ0ywSnBMhpJbFrikfccbX/XJlzU=";
+    };
+
+    postConfigure = elmPackages.fetchElmDeps {
+      elmPackages = import ./elm-srcs.nix;
+      elmVersion = elmPackages.elm.version;
+      registryDat = ./registry.dat;
+    };
+
+    preBuild =
+      let
+        # NOTE the node wrapper is required because yarn 2+ always executes elm as a node script
+        elmWrapperScript = writeScript "elm-wrapper" ''
+          #!/usr/bin/env node
+
+          var child_process = require('child_process');
+          child_process.spawn('${lib.getExe elmPackages.elm}', process.argv.slice(2), { stdio: 'inherit' })
+            .on('exit', process.exit);
+        '';
+      in
+      ''
+        cp ${elmWrapperScript} node_modules/elm/bin/elm
+      '';
+
+    buildPhase = ''
+      runHook preBuild
+      yarn run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r web/public $out
+      runHook postInstall
+    '';
+  });
+  executable = buildGoModule rec {
+    pname = "concourse-executable";
+    inherit version;
+    vendorHash = "sha256-2busKAFaQYE82XKCAx8BGOMjjs8WzqIxdpz+J45maoc=";
+    inherit src;
+
+    subPackages = [
+      "cmd/concourse"
+    ];
+    ldflags = [
+      "-s"
+      "-w"
+      "-X github.com/concourse/concourse.Version=${version}"
+    ];
+
+    preBuild = ''
+      cp -r ${webui}/public web
+    '';
+
+    doCheck = false; # Tests broken
+  };
+  init = stdenv.mkDerivation {
+    pname = "init";
+    inherit version;
+    src = "${src}/cmd/init";
+    buildInputs = [
+      glibc.static
+    ];
+    buildPhase = ''
+      mkdir -p $out
+      gcc -O2 -static -o $out/init init.c
+    '';
+  };
+  resource-types = stdenv.mkDerivation {
+    pname = "resource-types";
+    inherit version;
+    src = fetchTarball {
+      url = "https://github.com/concourse/concourse/releases/download/v${version}/concourse-${version}-linux-amd64.tgz";
+      sha256 = "0f0kblsig0d3j4swynxj16pa5iycxa92bd4pm5vzxqr3nn4w2ncl";
+    };
+    dontConfigure = true;
+    dontBuild = true;
+    installPhase = ''
+      mkdir -p $out
+      cp -r resource-types/* $out/
+    '';
+  };
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ${executable}/bin/concourse $out/bin/
+    cp ${cni-plugins}/bin/* $out/bin
+    cp -r ${resource-types} $out/resource-types
+  '';
+
+  passthru = {
+    tests = nixosTests.concourse;
+    updateScript = writeShellScript "update-concourse" ''
+      set -eu -o pipefail
+
+      # Update version, src and npm deps
+      ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH"
+
+      # Update elm deps
+      cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/web/elm/elm.json" elm.json
+      trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
+      ${lib.getExe elm2nix} convert > pkgs/by-name/co/concourse/elm-srcs.nix
+      ${lib.getExe nixfmt} pkgs/by-name/co/concourse/elm-srcs.nix
+      ${lib.getExe elm2nix} snapshot
+      cp registry.dat pkgs/by-name/co/concourse/registry.dat
+    '';
+  };
+
+}
diff --git a/pkgs/by-name/co/concourse/registry.dat b/pkgs/by-name/co/concourse/registry.dat
new file mode 100644
index 0000000000000000000000000000000000000000..88d9699398994bf9fb0946d1f0df372b84b325f0
GIT binary patch
literal 900
zcmZR80C@<-AkXDgl$n_4k(r!b%$b^#t6Nf(nwP@F$PATd;PA^2N=@<1%N7917H8%b
z<fQ7Rl~z?%GBUswu_Tsdm~em;q-Cb%GcvHibTg;s<gzCf<(C(y7BMm~Aq%r6RhFa{
zGcs@>3$i5V7o{>Xu%d`%l;q|x!bBJtKxVRJl#~>pi)9t(=P@E&4pPTfkXQt=8le;{
zT9lZVlAntZ1e?iPl$xGefhNdYT$awr02c)5W+}<cO@)g<+{0X2gziM{vdp5A(!?BH
zuubrw;su3La(-@ZX<lYYC2M+7VnGHQ!gHw7?3sBbDVfP7aNP_Hs0z41e%4K`C@D&0
zK`25~lapCo0#U=k4z~$a4R>y0Wl}0c5i7zVaGa-B6y)R=C6;97=M{4%rRF7P<R%tn
zBgH0$DwdMe;u0o!Y%}m=7iAVFW~Jt3XXX`i6{Y6pm!zg7mL$TXnSp^bH?gE7BelFZ
ziw6`y`9&$IMVWc&2s0SCa#PZaGSkvBOEUP1ODc0xbyIUvb5rw5idhi}i@PX4DKjr4
zH9aFSk3F}vD7Uo87%8eai%QZ`b5e2>^CUpFWESUJm>C%ArX-f6>K2!PEG%YZgeP8}
zqRPZP-HgQI?9`kbZm^=X{G!~%5+oB@ONvShOSwR%B_$T8nwc;m5<g2>W=TFcS0v^Y
KXL7@Xo&f+FPQ{-9

literal 0
HcmV?d00001

