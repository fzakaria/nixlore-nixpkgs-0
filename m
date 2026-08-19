From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helion: init at 1.1.0.0
Date: Wed, 19 Aug 2026 22:43:01 +0000
Message-ID: <554503.patch.504a37201a40@nixpkgs.nixlore.dev>
In-Reply-To: <554503@nixpkgs.nixlore.dev>
References: <554503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554503/commits/504a37201a4085d07d0de982a6f73c6b6b6a84e6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helion/deps.json   | 137 +++++++++++++++++++++++++
 pkgs/by-name/he/helion/package.nix | 156 +++++++++++++++++++++++++++++
 2 files changed, 293 insertions(+)
 create mode 100644 pkgs/by-name/he/helion/deps.json
 create mode 100644 pkgs/by-name/he/helion/package.nix

diff --git a/pkgs/by-name/he/helion/deps.json b/pkgs/by-name/he/helion/deps.json
new file mode 100644
index 000000000000..8d78a3c59ee8
--- /dev/null
+++ b/pkgs/by-name/he/helion/deps.json
@@ -0,0 +1,137 @@
+[
+  {
+    "pname": "GlmSharp-netstandard",
+    "version": "0.9.8.1",
+    "hash": "sha256-3MhsVLWdro61G421cQa5OmBDoCZJSTHTJNAOyFrOi3g="
+  },
+  {
+    "pname": "Helion.GLFW",
+    "version": "3.4.0.2",
+    "hash": "sha256-AqnjqGVH1IoarxU6XthVOzWWo9TpLxwWvIRoohmhVjw="
+  },
+  {
+    "pname": "Helion.HelionACS",
+    "version": "0.1.1-pre.52",
+    "hash": "sha256-r2pKcpi3vZ0+MgbaAuoeOdje2fSrhK6pBJPRXeXp+Yk="
+  },
+  {
+    "pname": "Helion.OpenALSoft",
+    "version": "1.25.2.3",
+    "hash": "sha256-G67ip+w+SrRRIYvKGll6P3AovCM1ZTEY/AY4Q+3Vp6U="
+  },
+  {
+    "pname": "Helion.SDLControllerWrapper",
+    "version": "3.0.0.3",
+    "hash": "sha256-ySbn/Qob6qysi3gWle9ekNSmXA/7jntHDmA/jKiAxaU="
+  },
+  {
+    "pname": "Helion.ZMusic",
+    "version": "3.1.3.1",
+    "hash": "sha256-Kq/fa+4lIWrh2O7vUcSzvhYhjVxb5Imw3QBEgfSMSd8="
+  },
+  {
+    "pname": "ini-parser-net8",
+    "version": "2.6.2.1",
+    "hash": "sha256-wigdPwd14Sxodf6P6HPDIgNivVFzARkhXqxccfqBFgQ="
+  },
+  {
+    "pname": "Microsoft.CodeAnalysis.Analyzers",
+    "version": "5.0.0-1.25277.114",
+    "hash": "sha256-hXFx5GL3XJBIO5uKWt3mBJtIkyHRC4EiF3M4N7vHTYc="
+  },
+  {
+    "pname": "NAudio.Core",
+    "version": "2.2.1",
+    "hash": "sha256-eUZF2/0w5IgGY9UtnZIk1VwwH6VCKP9iPJXVcseIc0c="
+  },
+  {
+    "pname": "NLog",
+    "version": "6.0.0",
+    "hash": "sha256-iCuTHBB+GIdg2zvcjlZRTYC/nf5z4NrGS5dD6x/RtGU="
+  },
+  {
+    "pname": "OpenTK",
+    "version": "4.9.4",
+    "hash": "sha256-ccsAGiHha/vjwzaFUiMKpyqCBWBn2ms3HKA3it8IkiY="
+  },
+  {
+    "pname": "OpenTK.Audio.OpenAL",
+    "version": "4.9.4",
+    "hash": "sha256-0W6ZRYmkfLjBbxzFwn/xc+DZ0Al/Z38GhVh6bTiViRQ="
+  },
+  {
+    "pname": "OpenTK.Compute",
+    "version": "4.9.4",
+    "hash": "sha256-KUPGHjCvdy6MROCDMfIKep2NLWrztrSTvETg7TyhC9M="
+  },
+  {
+    "pname": "OpenTK.Core",
+    "version": "4.9.4",
+    "hash": "sha256-x6akjBEULMH0mkejjsj83tQOglJ+iQ3XVAKThSSF1CE="
+  },
+  {
+    "pname": "OpenTK.Graphics",
+    "version": "4.9.4",
+    "hash": "sha256-naMNB/Bj5fEBrKTX3tHDd7sXb0WphKTezMmNjQDhhhE="
+  },
+  {
+    "pname": "OpenTK.Input",
+    "version": "4.9.4",
+    "hash": "sha256-kyNd0/TMoBmwNemBu90LkG48zEe/lRLt+jZXcaz/t9s="
+  },
+  {
+    "pname": "OpenTK.Mathematics",
+    "version": "4.9.4",
+    "hash": "sha256-rbZ5GckH4mNCCpL8UmU8REMb1CUuO+vbpZME47Cv/ak="
+  },
+  {
+    "pname": "OpenTK.redist.glfw",
+    "version": "3.4.0.44",
+    "hash": "sha256-xQW/0y8lg3HO1fCOVTHBJESfYOViX6YzK6F/LfWGGtU="
+  },
+  {
+    "pname": "OpenTK.Windowing.Common",
+    "version": "4.9.4",
+    "hash": "sha256-3ARiasvPQmwsw0/lkcOP5S7FYTS2oHfxKj3UaxWSjMk="
+  },
+  {
+    "pname": "OpenTK.Windowing.Desktop",
+    "version": "4.9.4",
+    "hash": "sha256-swlCfzH5xxC932AUK/ZrwmbBfKQFHDQmvZRCcc2RKdc="
+  },
+  {
+    "pname": "OpenTK.Windowing.GraphicsLibraryFramework",
+    "version": "4.9.4",
+    "hash": "sha256-WpUczvbGBTkMn3HR+ansIrzDz8nhtaSZPIDZ9wxrrqw="
+  },
+  {
+    "pname": "SixLabors.Fonts",
+    "version": "2.1.3",
+    "hash": "sha256-lUTFK7OBtiXU1gyROax4GXDRvNj3aqgGlZZvicc37VQ="
+  },
+  {
+    "pname": "SixLabors.ImageSharp",
+    "version": "3.1.11",
+    "hash": "sha256-MlRF+3SGfahbsB1pZGKMOrsfUCx//hCo7ECrXr03DpA="
+  },
+  {
+    "pname": "SixLabors.ImageSharp.Drawing",
+    "version": "2.1.7",
+    "hash": "sha256-LkStbMTvIPIXvkda4Xn1simHaH0mJHHuCI0+AaAS4/4="
+  },
+  {
+    "pname": "System.Data.DataSetExtensions",
+    "version": "4.5.0",
+    "hash": "sha256-qppO0L8BpI7cgaStqBhn6YJYFjFdSwpXlRih0XFsaT4="
+  },
+  {
+    "pname": "xBRZNet",
+    "version": "1.2.0",
+    "hash": "sha256-0Sd2gJOV6Aol3Nu+q2kCaJeZ9O5Med0ORm5kO/rBBOI="
+  },
+  {
+    "pname": "zdbspSharp",
+    "version": "1.0.9",
+    "hash": "sha256-AetM9dqtcYzGOY57sUWNpJkahWRJBcUPUCoCQmsn5No="
+  }
+]
diff --git a/pkgs/by-name/he/helion/package.nix b/pkgs/by-name/he/helion/package.nix
new file mode 100644
index 000000000000..f873c818f001
--- /dev/null
+++ b/pkgs/by-name/he/helion/package.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  buildDotnetModule,
+  dotnetCorePackages,
+  alsa-lib,
+  clang,
+  darwin,
+  desktopToDarwinBundle,
+  glib,
+  libdecor,
+  libGL,
+  libmpg123,
+  libpulseaudio,
+  libsndfile,
+  libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxrender,
+  libxxf86vm,
+  pipewire,
+  swift,
+  udev,
+  wayland,
+  zlib,
+  nix-update-script,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "helion";
+  version = "1.1.0.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Helion-Engine";
+    repo = "Helion";
+    tag = finalAttrs.version;
+    hash = "sha256-fqcwuoFJWtUdy9tOggQQ9Bk6dxqBeOg1FXG4womzjc8=";
+  };
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+
+  projectFile = "Client/Client.csproj";
+  nugetDeps = ./deps.json;
+
+  selfContainedBuild = true;
+  dotnetFlags = [
+    "-p:AOT=true"
+    "-p:SourceRevisionId=${finalAttrs.version}"
+  ];
+
+  patches = [
+    # Fix crash when the working directory is /, as in a darwin app bundle
+    # TODO: Remove after next version
+    (fetchpatch {
+      url = "https://github.com/Helion-Engine/Helion/commit/de2be15e824c0bed8466467bd8739993977ff23e.patch";
+      hash = "sha256-5v/27Xto/h/XR2x0G/NhjH1atwOrrCyAZ1nmWvy5LkM=";
+    })
+  ];
+
+  # Upstream links ZMusic's dependencies as static archives from Homebrew
+  # on darwin. Link the direct ones dynamically, like on linux.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Client/Client.csproj \
+      --replace-fail /opt/homebrew/opt/glib/lib/libglib-2.0.a -lglib-2.0 \
+      --replace-fail /opt/homebrew/opt/mpg123/lib/libmpg123.a -lmpg123 \
+      --replace-fail /opt/homebrew/opt/libsndfile/lib/libsndfile.a -lsndfile
+    sed -i '\#/opt/homebrew/#d' Client/Client.csproj
+  '';
+
+  nativeBuildInputs = [
+    clang
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  buildInputs = [
+    glib
+    libmpg123
+    libsndfile
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ]
+  # Required by the NativeAOT runtime on darwin
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    swift
+    darwin.ICU
+  ];
+
+  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libdecor
+    libGL
+    libpulseaudio
+    libx11
+    libxcursor
+    libxext
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxrender
+    libxxf86vm
+    pipewire
+    udev
+    wayland
+  ];
+
+  executables = [ "Helion" ];
+
+  postInstall = ''
+    install -Dm444 Assets/Misc/Helion.desktop -t $out/share/applications
+    install -Dm444 Assets/Misc/helion.svg $out/share/icons/hicolor/scalable/apps/Helion.svg
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Modern, fast-paced Doom FPS engine";
+    longDescription = ''
+      Helion is a Doom source port written in C# with a focus on performance. It
+      renders statically with a state management system to reconcile dynamic map
+      changes instead of walking the BSP tree, which makes very large maps
+      playable. It supports WADs targeting vanilla, Boom, MBF, MBF21, ID24 and
+      (partially) UDMF, and requires an OpenGL 3.3 capable GPU.
+    '';
+    homepage = "https://github.com/Helion-Engine/Helion";
+    changelog = "https://github.com/Helion-Engine/Helion/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [
+      iedame
+      keenanweaver
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
+    mainProgram = "Helion";
+  };
+})
