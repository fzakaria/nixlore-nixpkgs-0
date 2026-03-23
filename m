From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobilizon: 5.2.2 -> 5.2.3
Date: Mon, 23 Mar 2026 15:15:27 +0000
Message-ID: <502679.patch.b72a2629687d@nixpkgs.nixlore.dev>
In-Reply-To: <502679@nixpkgs.nixlore.dev>
References: <502679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502679/commits/b72a2629687d1f4558133422f212a87aa959e04f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://framagit.org/framasoft/mobilizon/-/releases/5.2.3
---
 pkgs/by-name/mo/mobilizon/common.nix   |  4 +-
 pkgs/by-name/mo/mobilizon/frontend.nix |  2 +-
 pkgs/by-name/mo/mobilizon/mix.nix      | 92 +++++++++++++-------------
 pkgs/by-name/mo/mobilizon/package.nix  | 16 ++---
 4 files changed, 57 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/mo/mobilizon/common.nix b/pkgs/by-name/mo/mobilizon/common.nix
index eceabe6fc7e4..bcc8494681e0 100644
--- a/pkgs/by-name/mo/mobilizon/common.nix
+++ b/pkgs/by-name/mo/mobilizon/common.nix
@@ -2,13 +2,13 @@
 rec {
 
   pname = "mobilizon";
-  version = "5.2.2";
+  version = "5.2.3";
 
   src = fetchFromGitLab {
     domain = "framagit.org";
     owner = "kaihuri";
     repo = pname;
     tag = version;
-    hash = "sha256-SPkkanqEuxcZ7x0rqRk0pcB2c2rg08DcTO+SWP4cEqk=";
+    hash = "sha256-uMMmRP3T9KlF+S0xDk2rY2bqEjjM8zWJVRbegth4pdw=";
   };
 }
diff --git a/pkgs/by-name/mo/mobilizon/frontend.nix b/pkgs/by-name/mo/mobilizon/frontend.nix
index fa13cd878b9f..6861254546bd 100644
--- a/pkgs/by-name/mo/mobilizon/frontend.nix
+++ b/pkgs/by-name/mo/mobilizon/frontend.nix
@@ -11,7 +11,7 @@ in
 buildNpmPackage {
   inherit (common) pname version src;
 
-  npmDepsHash = "sha256-zcYx7Iv+fWMSr1BeX4C9DXwugRq8z+lNhNcwoCz1Pug=";
+  npmDepsHash = "sha256-nqjqRdIF583cmUd/mg9+PogA8Tpo5mfh0R9IylDpWZg=";
 
   nativeBuildInputs = [ imagemagick ];
 
diff --git a/pkgs/by-name/mo/mobilizon/mix.nix b/pkgs/by-name/mo/mobilizon/mix.nix
index 2c1c2e27e078..f62eed115866 100644
--- a/pkgs/by-name/mo/mobilizon/mix.nix
+++ b/pkgs/by-name/mo/mobilizon/mix.nix
@@ -17,12 +17,12 @@ let
     {
       absinthe = buildMix rec {
         name = "absinthe";
-        version = "1.9.0";
+        version = "1.9.1";
 
         src = fetchHex {
           pkg = "absinthe";
           version = "${version}";
-          sha256 = "db65993420944ad90e932827663d4ab704262b007d4e3900cd69615f14ccc8ce";
+          sha256 = "d93e1aa61d68b974f48d5660104cb911ae045ee3a5d69954d251f91f3dbe2077";
         };
 
         beamDeps = [
@@ -100,12 +100,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.10.1";
+        version = "1.10.3";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "4b4c35f273030e44268ace53bf3d5991dfc385c77374244e2f960876547671aa";
+          sha256 = "99a52d909c48db65ca598e1962797659e3c0f1d06e825a50c3d75b74a5e2db18";
         };
 
         beamDeps = [
@@ -150,12 +150,12 @@ let
 
       castore = buildMix rec {
         name = "castore";
-        version = "1.0.17";
+        version = "1.0.18";
 
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "12d24b9d80b910dd3953e165636d68f147a31db945d2dcb9365e441f8b5351e5";
+          sha256 = "f393e4fe6317829b158fb74d86eb681f737d2fe326aa61ccf6293c4104957e34";
         };
 
         beamDeps = [ ];
@@ -176,12 +176,12 @@ let
 
       cldr_utils = buildMix rec {
         name = "cldr_utils";
-        version = "2.29.1";
+        version = "2.29.5";
 
         src = fetchHex {
           pkg = "cldr_utils";
           version = "${version}";
-          sha256 = "3844a0a0ed7f42e6590ddd8bd37eb4b1556b112898f67dea3ba068c29aabd6c2";
+          sha256 = "962d3a2028b232ee0a5373941dc411028a9442f53444a4d5d2c354f687db1835";
         };
 
         beamDeps = [
@@ -245,12 +245,12 @@ let
 
       credo = buildMix rec {
         name = "credo";
-        version = "1.7.15";
+        version = "1.7.17";
 
         src = fetchHex {
           pkg = "credo";
           version = "${version}";
-          sha256 = "291e8645ea3fea7481829f1e1eb0881b8395db212821338e577a90bf225c5607";
+          sha256 = "1eb5645c835f0b6c9b5410f94b5a185057bcf6d62a9c2b476da971cde8749645";
         };
 
         beamDeps = [
@@ -294,12 +294,12 @@ let
 
       db_connection = buildMix rec {
         name = "db_connection";
-        version = "2.8.1";
+        version = "2.9.0";
 
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "a61a3d489b239d76f326e03b98794fb8e45168396c925ef25feb405ed09da8fd";
+          sha256 = "17d502eacaf61829db98facf6f20808ed33da6ccf495354a41e64fe42f9c509c";
         };
 
         beamDeps = [ telemetry ];
@@ -472,12 +472,12 @@ let
 
       ecto_sql = buildMix rec {
         name = "ecto_sql";
-        version = "3.13.4";
+        version = "3.13.5";
 
         src = fetchHex {
           pkg = "ecto_sql";
           version = "${version}";
-          sha256 = "2b38cf0749ca4d1c5a8bcbff79bbe15446861ca12a61f9fba604486cb6b62a14";
+          sha256 = "aa36751f4e6a2b56ae79efb0e088042e010ff4935fc8684e74c23b1f49e25fdc";
         };
 
         beamDeps = [
@@ -555,12 +555,12 @@ let
 
       ex_cldr = buildMix rec {
         name = "ex_cldr";
-        version = "2.44.1";
+        version = "2.47.2";
 
         src = fetchHex {
           pkg = "ex_cldr";
           version = "${version}";
-          sha256 = "3880cd6137ea21c74250cd870d3330c4a9fdec07fabd5e37d1b239547929e29b";
+          sha256 = "4a7cef380a1c2546166b45d6ee5e8e2f707ea695b12ae6dadd250201588b4f16";
         };
 
         beamDeps = [
@@ -574,12 +574,12 @@ let
 
       ex_cldr_calendars = buildMix rec {
         name = "ex_cldr_calendars";
-        version = "2.4.1";
+        version = "2.4.2";
 
         src = fetchHex {
           pkg = "ex_cldr_calendars";
           version = "${version}";
-          sha256 = "e29b2b186ce2832cc0da1574944cf206dd221da13b3da98c80da62d6ab71b343";
+          sha256 = "ab69fd04bc1ae18baf9d2e57335d4754c5ac263076ea397eb112621702251fe5";
         };
 
         beamDeps = [
@@ -591,12 +591,12 @@ let
 
       ex_cldr_currencies = buildMix rec {
         name = "ex_cldr_currencies";
-        version = "2.16.5";
+        version = "2.17.1";
 
         src = fetchHex {
           pkg = "ex_cldr_currencies";
           version = "${version}";
-          sha256 = "4397179028f0a7389de278afd0239771f39ba8d1984ce072bc9b715fa28f30d3";
+          sha256 = "e266a0a61f4c7d83608154d49b59e4d7485b2aaa7ba1d0e17b3c55910595de51";
         };
 
         beamDeps = [
@@ -607,12 +607,12 @@ let
 
       ex_cldr_dates_times = buildMix rec {
         name = "ex_cldr_dates_times";
-        version = "2.25.2";
+        version = "2.25.6";
 
         src = fetchHex {
           pkg = "ex_cldr_dates_times";
           version = "${version}";
-          sha256 = "3766037b28d0ba576a33ba432f2d5c4c437ed79ab18c343df543e34a23858d0a";
+          sha256 = "926ff5662b849f86088832ee66b61a96aab0fa5a54d5e14240e08ad3030663e2";
         };
 
         beamDeps = [
@@ -639,12 +639,12 @@ let
 
       ex_cldr_numbers = buildMix rec {
         name = "ex_cldr_numbers";
-        version = "2.37.0";
+        version = "2.38.1";
 
         src = fetchHex {
           pkg = "ex_cldr_numbers";
           version = "${version}";
-          sha256 = "adc011aad34ab545e1d53ae248891479efcd25ba51f662822ec7c5083d0122f8";
+          sha256 = "4f95738f1dc4e821485e52226666f7691c9276bf6eba49cba8d23c8a2db05e84";
         };
 
         beamDeps = [
@@ -676,12 +676,12 @@ let
 
       ex_doc = buildMix rec {
         name = "ex_doc";
-        version = "0.39.3";
+        version = "0.40.1";
 
         src = fetchHex {
           pkg = "ex_doc";
           version = "${version}";
-          sha256 = "0590955cf7ad3b625780ee1c1ea627c28a78948c6c0a9b0322bd976a079996e1";
+          sha256 = "bcef0e2d360d93ac19f01a85d58f91752d930c0a30e2681145feea6bd3516e00";
         };
 
         beamDeps = [
@@ -874,12 +874,12 @@ let
 
       floki = buildMix rec {
         name = "floki";
-        version = "0.38.0";
+        version = "0.38.1";
 
         src = fetchHex {
           pkg = "floki";
           version = "${version}";
-          sha256 = "a5943ee91e93fb2d635b612caf5508e36d37548e84928463ef9dd986f0d1abd9";
+          sha256 = "e744bf0db7ee34b2c8b62767f04071107af0516a81144b9a2f73fe0494200e5b";
         };
 
         beamDeps = [ ];
@@ -1502,12 +1502,12 @@ let
 
       oban = buildMix rec {
         name = "oban";
-        version = "2.20.2";
+        version = "2.20.3";
 
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "523365ef0217781c061d15f496e3200a5f1b43e08b1a27c34799ef8bfe95815f";
+          sha256 = "075ffbf1279a96bec495bc63d647b08929837d70bcc0427249ffe4d1dddaec33";
         };
 
         beamDeps = [
@@ -1546,12 +1546,12 @@ let
 
       phoenix = buildMix rec {
         name = "phoenix";
-        version = "1.8.3";
+        version = "1.8.5";
 
         src = fetchHex {
           pkg = "phoenix";
           version = "${version}";
-          sha256 = "36169f95cc2e155b78be93d9590acc3f462f1e5438db06e6248613f27c80caec";
+          sha256 = "83b2bb125127e02e9f475c8e3e92736325b5b01b0b9b05407bcb4083b7a32485";
         };
 
         beamDeps = [
@@ -1632,12 +1632,12 @@ let
 
       phoenix_live_view = buildMix rec {
         name = "phoenix_live_view";
-        version = "1.1.19";
+        version = "1.1.27";
 
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "d5ad357d6b21562a5b431f0ad09dfe76db9ce5648c6949f1aac334c8c4455d32";
+          sha256 = "415735d0b2c612c9104108b35654e977626a0cb346711e1e4f1ed16e3c827ede";
         };
 
         beamDeps = [
@@ -1757,12 +1757,12 @@ let
 
       postgrex = buildMix rec {
         name = "postgrex";
-        version = "0.21.1";
+        version = "0.22.0";
 
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "27d8d21c103c3cc68851b533ff99eef353e6a0ff98dc444ea751de43eb48bdac";
+          sha256 = "a68c4261e299597909e03e6f8ff5a13876f5caadaddd0d23af0d0a61afcc5d84";
         };
 
         beamDeps = [
@@ -1968,12 +1968,12 @@ let
 
       swoosh = buildMix rec {
         name = "swoosh";
-        version = "1.20.0";
+        version = "1.23.1";
 
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "13e610f709bae54851d68afb6862882aa646e5c974bf49e3bf5edd84a73cf213";
+          sha256 = "3193813b462d6dd519e907c680df04988c47bae372b4159e0c4c9f1c42dffea3";
         };
 
         beamDeps = [
@@ -1990,12 +1990,12 @@ let
 
       telemetry = buildRebar3 rec {
         name = "telemetry";
-        version = "1.3.0";
+        version = "1.4.1";
 
         src = fetchHex {
           pkg = "telemetry";
           version = "${version}";
-          sha256 = "7015fc8919dbe63764f4b4b87a95b7c0996bd539e0d499be6ec9d7f3875b79e6";
+          sha256 = "2172e05a27531d3d31dd9782841065c50dd5c3c7699d95266b2edd54c2dafa1c";
         };
 
         beamDeps = [ ];
@@ -2003,12 +2003,12 @@ let
 
       tesla = buildMix rec {
         name = "tesla";
-        version = "1.15.3";
+        version = "1.16.0";
 
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "98bb3d4558abc67b92fb7be4cd31bb57ca8d80792de26870d362974b58caeda7";
+          sha256 = "eb3bdfc0c6c8a23b4e3d86558e812e3577acff1cb4acb6cfe2da1985a1035b89";
         };
 
         beamDeps = [
@@ -2053,12 +2053,12 @@ let
 
       tls_certificate_check = buildRebar3 rec {
         name = "tls_certificate_check";
-        version = "1.31.0";
+        version = "1.32.0";
 
         src = fetchHex {
           pkg = "tls_certificate_check";
           version = "${version}";
-          sha256 = "9d2b41b128d5507bd8ad93e1a998e06d0ab2f9a772af343f4c00bf76c6be1532";
+          sha256 = "38e38db768244d808e11ed27f812e7d927ea5f999007b07d0473db44d7f7cc51";
         };
 
         beamDeps = [ ssl_verify_fun ];
@@ -2066,12 +2066,12 @@ let
 
       tz_world = buildMix rec {
         name = "tz_world";
-        version = "1.4.1";
+        version = "1.4.2";
 
         src = fetchHex {
           pkg = "tz_world";
           version = "${version}";
-          sha256 = "9173ba7aa7c5e627e23adfc0c8d001a56a7072d5bdc8d3a94e4cd44e25decba1";
+          sha256 = "ee260d860d475a1a0fa7cd5d76b114007dbbc902144b61d1ca24e6bc23432a4c";
         };
 
         beamDeps = [
diff --git a/pkgs/by-name/mo/mobilizon/package.nix b/pkgs/by-name/mo/mobilizon/package.nix
index 6921b882f3a8..e8edf574524c 100644
--- a/pkgs/by-name/mo/mobilizon/package.nix
+++ b/pkgs/by-name/mo/mobilizon/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   callPackage,
-  writeShellScriptBin,
+  writeScript,
   beam,
   mix2nix,
   fetchFromGitHub,
@@ -51,8 +51,8 @@ beamPackages.mixRelease rec {
             repo = "cldr";
             rev = "v${old.version}";
             hash =
-              assert old.version == "2.44.1";
-              "sha256-5XLPQYDW9yV0ZkWbyiB2s213GTccFjdqckBmx09n4eE=";
+              assert old.version == "2.47.2";
+              "sha256-XiShurm4i/Qxop1nE4Z/8tMj5953kUqn+4kBrILxO+Y=";
           };
           postInstall = ''
             cp $src/priv/cldr/locales/* $out/lib/erlang/lib/ex_cldr-${old.version}/priv/cldr/locales/
@@ -141,11 +141,11 @@ beamPackages.mixRelease rec {
 
   passthru = {
     tests = { inherit (nixosTests) mobilizon; };
-    updateScript = writeShellScriptBin "update.sh" ''
-      set -eou pipefail
+    updateScript = writeScript "update-mobilizon" ''
+      set -euo pipefail
 
-      ${lib.getExe mix2nix} '${src}/mix.lock' > pkgs/servers/mobilizon/mix.nix
-      ${lib.getExe nixfmt} pkgs/servers/mobilizon/mix.nix
+      ${lib.getExe mix2nix} '${src}/mix.lock' > pkgs/by-name/mo/mobilizon/mix.nix
+      ${lib.getExe nixfmt} pkgs/by-name/mo/mobilizon/mix.nix
     '';
     elixirPackage = beamPackages.elixir;
     inherit mixNixDeps;
@@ -154,7 +154,7 @@ beamPackages.mixRelease rec {
   meta = {
     description = "Mobilizon is an online tool to help manage your events, your profiles and your groups";
     homepage = "https://joinmobilizon.org/";
-    changelog = "https://framagit.org/framasoft/mobilizon/-/releases/${src.tag}";
+    changelog = "https://framagit.org/kaihuri/mobilizon/-/releases/${src.tag}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       minijackson
