From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stirling-pdf: 3.1.0 -> 3.2.2
Date: Thu, 22 Oct 2026 16:19:56 +0000
Message-ID: <577438.patch.98770a3a9a09@nixpkgs.nixlore.dev>
In-Reply-To: <577438@nixpkgs.nixlore.dev>
References: <577438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577438/commits/98770a3a9a090a223143d8481eea2d4492373df4
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/deps.json        | 72 +++++++++----------
 .../desktop-jlink-staged-jar.patch            |  7 ++
 pkgs/by-name/st/stirling-pdf/package.nix      | 29 ++++----
 3 files changed, 59 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/st/stirling-pdf/desktop-jlink-staged-jar.patch

diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index 315e43040e4b..80bf4dc47c58 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -1532,45 +1532,45 @@
    "module": "sha256-PYeNuf/U6VnDD5qDZqiMItAB6bMkN419vu2YVo5+xVk=",
    "pom": "sha256-FbSDHoT1ylLdN8HW4XCaKQfi6bwqnD6hPyggMd4MATU="
   },
-  "com/stirling#jpdfium-natives-darwin-arm64/1.1.5": {
-   "jar": "sha256-Q4G2bou+eYXXiTgKQxg8Qp0xbqZ1p4egmJLvEvwsySg=",
-   "module": "sha256-r1AKaTrhNM83bHwBLrhHTTzS9j2D8q+eWIC5avE/e5k=",
-   "pom": "sha256-eFI8UvGqj8pU8KYTMspVfcllzBvrL8uEs/rj3Y8E4ZM="
-  },
-  "com/stirling#jpdfium-natives-darwin-x64/1.1.5": {
-   "jar": "sha256-HPVQCesZHVcxQH9QaDhTOOh41mJLB0mOrDhk3hLTNug=",
-   "module": "sha256-URDGsBL/ZNSDm5a5CmRVeaW9OIrxrTr7aEI65D7REAo=",
-   "pom": "sha256-XP1k7+xOVyUcJfd69+N3HBPjlhg+kebVUemsA7oSt2o="
-  },
-  "com/stirling#jpdfium-natives-linux-arm64/1.1.5": {
-   "jar": "sha256-k5SdaPFq8YiWTaw8zPLLESCc6+NY8OuVpzJy661tXpg=",
-   "module": "sha256-hlyV2SpAdCnV3u2rxVrIUFFmhBj80gK26XnIVVL3xjg=",
-   "pom": "sha256-D+NDqa6nh42O10LR72cYuUuXERf7NRiusLYw/IgzVmc="
-  },
-  "com/stirling#jpdfium-natives-linux-musl-arm64/1.1.5": {
+  "com/stirling#jpdfium-natives-darwin-arm64/1.1.6": {
+   "jar": "sha256-gQA9oKI+OZnPh/JwF7fiDP68stPumJXCgjyWUCtzwEo=",
+   "module": "sha256-dD0wIPZgPFtGL1xoN8JeaOvH1J8CvRQkviXVftt3u0k=",
+   "pom": "sha256-/Gjz37cLbxmT8jQRCmEn/dzeTyUh0QXQQ9I4UYaFZgY="
+  },
+  "com/stirling#jpdfium-natives-darwin-x64/1.1.6": {
+   "jar": "sha256-zPva/kGGyKLOucRQve3UHJH4fE/PbJz6dUCz2Jk0YdA=",
+   "module": "sha256-6cIrxhO1dWaLx+DXvsNcnuCG6cBKpfycrJ6kZmLd9gk=",
+   "pom": "sha256-OmlxKsjkYZDzB9Fkw15aDsAC57bmNJpRgnP75e8XBLs="
+  },
+  "com/stirling#jpdfium-natives-linux-arm64/1.1.6": {
+   "jar": "sha256-prsvIj6jFkg4Aulju97nIPn2sLq8z9BKIqbIXjuUKXI=",
+   "module": "sha256-ZzcMPOANM4n5js021BIrgkO0/RNkzjV+Mp+j1niNoUY=",
+   "pom": "sha256-Y08IeDmLY7yfmVFnixiETBBBKj1qgWKc6i72A5poofc="
+  },
+  "com/stirling#jpdfium-natives-linux-musl-arm64/1.1.6": {
    "jar": "sha256-NfsuYe7/eR2nLYgFZ0scUEbE+acfFHJJTvTmSSodcrA=",
-   "module": "sha256-Qtq+06MutNhEo3wwJduGfuIkcJO6VieXjNfz5rujFtA=",
-   "pom": "sha256-0dhlAA9CLPwBy3bpjJ+F/f1NNgmxyoygm3wggvFKa/0="
+   "module": "sha256-U9jLGXCkPeRfvsvBpAEkJkgKb7D3CQHKIdomoghvMwc=",
+   "pom": "sha256-sGKG2zXuWrfqzI3utym0wO+O+Cjg02ftZ12Z2XwBmmg="
   },
-  "com/stirling#jpdfium-natives-linux-musl-x64/1.1.5": {
+  "com/stirling#jpdfium-natives-linux-musl-x64/1.1.6": {
    "jar": "sha256-fZaVty73NWzmZPZMfdIo5SBhXDs2tqzqUgcqmLpqRsE=",
-   "module": "sha256-ttKHcVOwnCmyVrNAqP6Z6QnO6H7fFtmUDxl6jsnBaP8=",
-   "pom": "sha256-N06BwlDoTAPqeuK/d3hj7vFYjLQ/Wbp7ZuuOvOWKW5c="
-  },
-  "com/stirling#jpdfium-natives-linux-x64/1.1.5": {
-   "jar": "sha256-jYLbUKz+9zpTo3ezZ2DgnSbaV02eWlvFJzEPdE+3WoE=",
-   "module": "sha256-2m1HPEALVoNYSzURoxls4u6G1GYa3QQRjGE2uv9m4c8=",
-   "pom": "sha256-o6w9qkKvAJCJJe7JByPBdl95AC5QtlwDqNohFt3PnMU="
-  },
-  "com/stirling#jpdfium-natives-windows-x64/1.1.5": {
-   "jar": "sha256-pIJo3FUyYp0aC+GW2itHKK7bRwPg8/5/TNh8fPbidgA=",
-   "module": "sha256-yzq17QfT0PfdAVSzjBQyTbh2c1U7wGG9EEExXheir6w=",
-   "pom": "sha256-nT8T4nlRWqvpKZZ+3PFdUOyXGt6Hk+f4sVFcjWNgsIc="
-  },
-  "com/stirling#jpdfium/1.1.5": {
-   "jar": "sha256-ZKX1+QKI3UintEBIcKwNTBaDptX2VZFuenrUy2XW4MU=",
-   "module": "sha256-Ga53+vajqiZToSngdQnZpqOUBXTnN0y974WQ1F67u7w=",
-   "pom": "sha256-KvYcD/OwdddoPSWvRKu4Xb30KQwh1gyVhJuUxGIjJgc="
+   "module": "sha256-8/0mfU8oTVkbbtXCZdPw+Md7Yv4j2XUkJYXizUT+RVI=",
+   "pom": "sha256-p9hdFSwAbfTPYoJSiUeRosXb/Htc6OH/lrrw1XBkNuA="
+  },
+  "com/stirling#jpdfium-natives-linux-x64/1.1.6": {
+   "jar": "sha256-Qqf5CKHR9oFT5Q6aQGtjqSRq35L700G/Evh1ByEDVMs=",
+   "module": "sha256-Xjezabezd2P7ZGVNaEZjbXbaTKFEw33cljearh1k0PQ=",
+   "pom": "sha256-QIb8W1bQmgOx6b370Xgsl5TS8YTr9DPDrzuoTFH8DAs="
+  },
+  "com/stirling#jpdfium-natives-windows-x64/1.1.6": {
+   "jar": "sha256-sPcDmbsOK2cNg7DCS4T4l2tvzA/yFXfd+mr+5GDysJU=",
+   "module": "sha256-KeA0UT+/w33H0khMfk8OKQADTJJLlQClmSKuW4+FphY=",
+   "pom": "sha256-cYol1U983eJl81a13Dsm3JsKoNkvmakd/YY8BH47dTc="
+  },
+  "com/stirling#jpdfium/1.1.6": {
+   "jar": "sha256-FwKdJSOeDFerqVmTi5Jqcyl5UqkyJrBP9ChgNK/UcFI=",
+   "module": "sha256-s4uWWgBi5+Vg0nHuHWQ426vgMX/ho05LEwjgX7fLagA=",
+   "pom": "sha256-2zmRTJhz/8EGVjbQ2X6qNlH/QVz1w1YXZhupvu6jBRA="
   },
   "com/stirling#stirling-office-convert-legacy/0.2.2": {
    "jar": "sha256-9XsXwUyRMY4nwQnkYpVbwE1k/T1nxueaUAc+hjQl/jc=",
diff --git a/pkgs/by-name/st/stirling-pdf/desktop-jlink-staged-jar.patch b/pkgs/by-name/st/stirling-pdf/desktop-jlink-staged-jar.patch
new file mode 100644
index 000000000000..084e46aa8243
--- /dev/null
+++ b/pkgs/by-name/st/stirling-pdf/desktop-jlink-staged-jar.patch
@@ -0,0 +1,7 @@
+--- a/.taskfiles/desktop.yml
++++ b/.taskfiles/desktop.yml
+@@ -125,2 +125,4 @@
+       - node frontend/scripts/stage-backend-jar.mjs app/core/build/libs frontend/src-tauri/libs
++    status:
++      - test -f frontend/src-tauri/libs/stirling-pdf-*.jar
+   jlink:runtime:
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 9d8d90b54425..8c63e3326481 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     "stirling-pdf"
     + lib.optionalString isDesktopVariant "-desktop"
     + lib.optionalString (!isDesktopVariant && !withAdditionalFeatures) "-free";
-  version = "3.1.0";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
@@ -78,14 +78,14 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     hash =
       if withAdditionalFeatures || isDesktopVariant then
-        "sha256-u6/OpRTym9SHZZVi4I/aKoH9hq8YEGbg4rz0/bxmLuo="
+        "sha256-sAt0NGIyxr5WxFo0/AibEQhXr+G91EhIf/gwerpxOAw="
       else
-        "sha256-GKky6Z/cu7NLuEk/f963zg1U5QwzxbqPEXzSdLmvqhA=";
+        "sha256-Fk+VSxC2011/a0XEjNYBu/kIR3YKfZGDnIbYlC4xZlM=";
     # The public cache must not distribute directories under the upstream
     # User License when building the MIT-only server.
     postFetch = lib.optionalString (!withAdditionalFeatures && !isDesktopVariant) ''
       rm -rf "$out/app/proprietary" "$out/app/saas" "$out/engine"
-      rm -rf "$out/frontend/editor/src/"{proprietary,desktop,saas,cloud,prototypes,portal,portal-saas}
+      rm -rf "$out/frontend/src/editor/"{proprietary,desktop,saas,cloud,prototypes,portal,portal-saas}
     '';
   };
 
@@ -104,6 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Avoid a 280 MiB temporary char array in the oversized-input test.
     ./avoid-oversize-test-oom.patch
+
+    # Keep the staged backend jar when running the desktop jlink tasks.
+    ./desktop-jlink-staged-jar.patch
   ]
   ++ lib.optionals (withAdditionalFeatures || isDesktopVariant) [
     ./skip-proprietary-network-test.patch
@@ -121,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString isDesktopVariant ''
     # Nixpkgs does not produce artifacts for Stirling-PDF's upstream updater
     # and does not have access to upstream's private signing key.
-    substituteInPlace frontend/editor/src-tauri/tauri.conf.json \
+    substituteInPlace frontend/src-tauri/tauri.conf.json \
       --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false'
   '';
 
@@ -131,10 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
     name = "stirling-pdf-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src patches;
     postPatch = "cd ${finalAttrs.npmRoot}";
-    hash = "sha256-N3Af1XbFkSnA2xVb+hm08TJiMpas01r+qxFZbMeFmZ8=";
+    hash = "sha256-VtVGLFuRz0iZHqkk9W7ANmH5dwV9gL5nNH/oaYH2tMQ=";
   };
 
-  cargoRoot = "frontend/editor/src-tauri";
+  cargoRoot = "frontend/src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -145,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       patches
       cargoRoot
       ;
-    hash = "sha256-HLC1nknDiN4Gzws6cu3lV3zo2vzeoTyqu4qsiq3688c=";
+    hash = "sha256-f8IwPIIIBmvzjH9m/XAUjFNkOtgxfShBUKdnXGzkN8A=";
   };
 
   mitmCache = gradle.fetchDeps {
@@ -217,12 +220,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     # this simulates what the desktop:jlink:jar would do
     gradle bootJar
-    install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar -t ./frontend/editor/src-tauri/libs
+    install -Dm644 ./app/core/build/libs/stirling-pdf-*.jar -t ./frontend/src-tauri/libs
 
     # creates as minimal jre via jlink
     task desktop:jlink:runtime
 
-    substituteInPlace frontend/editor/src-tauri/stirling-pdf.desktop \
+    substituteInPlace frontend/src-tauri/stirling-pdf.desktop \
       --replace-fail 'MimeType=application/pdf;' 'MimeType=application/pdf;x-scheme-handler/stirlingpdf;'
   '';
 
@@ -245,11 +248,11 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withAdditionalFeatures ''
     install -Dm644 app/proprietary/LICENSE $out/share/licenses/stirling-pdf/app-proprietary-LICENSE
-    install -Dm644 frontend/editor/src/proprietary/LICENSE $out/share/licenses/stirling-pdf/frontend-proprietary-LICENSE
+    install -Dm644 frontend/src/editor/proprietary/LICENSE $out/share/licenses/stirling-pdf/frontend-proprietary-LICENSE
   ''
   + lib.optionalString isDesktopVariant ''
-    install -Dm644 frontend/editor/src/desktop/LICENSE $out/share/licenses/stirling-pdf/frontend-desktop-LICENSE
-    install -Dm644 frontend/editor/src/proprietary/LICENSE $out/share/licenses/stirling-pdf/frontend-proprietary-LICENSE
+    install -Dm644 frontend/src/editor/desktop/LICENSE $out/share/licenses/stirling-pdf/frontend-desktop-LICENSE
+    install -Dm644 frontend/src/editor/proprietary/LICENSE $out/share/licenses/stirling-pdf/frontend-proprietary-LICENSE
   ''
   + lib.optionalString (isDesktopVariant && stdenv.hostPlatform.isDarwin) ''
     makeWrapper "$out/Applications/Stirling PDF.app/Contents/MacOS/Stirling-PDF" "$out/bin/stirling-pdf"
