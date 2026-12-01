From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quiver-launcher-unwrapped: 3.5.1 -> 4.2.0
Date: Tue, 01 Dec 2026 23:36:53 +0000
Message-ID: <596338.patch.1533d0c163ff@nixpkgs.nixlore.dev>
In-Reply-To: <596338@nixpkgs.nixlore.dev>
References: <596338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596338/commits/1533d0c163ff6feb5dfd16dcbeabdea21e6ff4a4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tgeorgiadis/quiver-launcher/releases/tag/v4.2.0
---
 .../qu/quiver-launcher-unwrapped/deps.json    | 302 ------------------
 .../qu/quiver-launcher-unwrapped/package.nix  | 158 +++++----
 2 files changed, 72 insertions(+), 388 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quiver-launcher-unwrapped/deps.json

diff --git a/pkgs/by-name/qu/quiver-launcher-unwrapped/deps.json b/pkgs/by-name/qu/quiver-launcher-unwrapped/deps.json
deleted file mode 100644
index 88d01d0aa317..000000000000
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/deps.json
+++ /dev/null
@@ -1,302 +0,0 @@
-[
-  {
-    "pname": "AsyncImageLoader.Avalonia",
-    "version": "3.8.0",
-    "hash": "sha256-sfIxMXp9DA502O8XrYIuUe/H6UE7ma25cs6C/73XvT8="
-  },
-  {
-    "pname": "Avalonia",
-    "version": "12.0.0",
-    "hash": "sha256-pBn3o40TTYAPtjcfvaVK6wMFNSY7AHEE5wU4zDUj4FA="
-  },
-  {
-    "pname": "Avalonia",
-    "version": "12.1.1",
-    "hash": "sha256-GTv2rouQKTrLcryoodYujka0YKSFJ/Xx8Y9ikHPZ130="
-  },
-  {
-    "pname": "Avalonia.Angle.Windows.Natives",
-    "version": "2.1.27548.20260419",
-    "hash": "sha256-dtZ5AQl+kXPRVe/EwrfSyOMSLywuBBUCjrDIhHijhvk="
-  },
-  {
-    "pname": "Avalonia.BuildServices",
-    "version": "11.3.2",
-    "hash": "sha256-6wx06tjSKWQOlX2czdp6Wh0nuwVapx5qf/s8Qj5we40="
-  },
-  {
-    "pname": "Avalonia.Desktop",
-    "version": "12.1.1",
-    "hash": "sha256-b7yunwfT7+hBPzW3hh+PX6s8sYpVfIpum7QxPiUNQAA="
-  },
-  {
-    "pname": "Avalonia.Fonts.Inter",
-    "version": "12.1.1",
-    "hash": "sha256-mt0zAlHoW5t+oTpu5wi43IQvZWAYsBPztYSinvfOF9k="
-  },
-  {
-    "pname": "Avalonia.FreeDesktop",
-    "version": "12.1.1",
-    "hash": "sha256-w61F1fA/RZdT25xtJWRes2SEYS1ixc797cUOfRu4tmM="
-  },
-  {
-    "pname": "Avalonia.FreeDesktop.AtSpi",
-    "version": "12.1.1",
-    "hash": "sha256-c+B2eV5v/gZgBZqj4Z1QeJbHgyPJEenyFCutiQBUwRU="
-  },
-  {
-    "pname": "Avalonia.HarfBuzz",
-    "version": "12.1.1",
-    "hash": "sha256-7lChqcimsELWLlx3J1VhHJq3V0AoZ5iSHstZrT7ItBA="
-  },
-  {
-    "pname": "Avalonia.Headless",
-    "version": "12.1.1",
-    "hash": "sha256-KbuU968K5xFXVIRu2VYKdFinuOTD9r4//u6sBqvIYu8="
-  },
-  {
-    "pname": "Avalonia.Headless.XUnit",
-    "version": "12.1.1",
-    "hash": "sha256-+lz8w5/FxT4SZff8+Xq7tPm43ejL96k2yw1S1pFQxoQ="
-  },
-  {
-    "pname": "Avalonia.Native",
-    "version": "12.1.1",
-    "hash": "sha256-1VfWF3vFifgBiuM1LV6v6s6Dbh0uUQ+CHL3PxmtWlVI="
-  },
-  {
-    "pname": "Avalonia.Remote.Protocol",
-    "version": "12.1.1",
-    "hash": "sha256-Ewx9x7XsVrmv3Z2TkqVzTASxloSijLftrkYB9YK5MBE="
-  },
-  {
-    "pname": "Avalonia.Skia",
-    "version": "12.1.1",
-    "hash": "sha256-9oPb5fXc395iy4vuDMdeO5vsldn5JHlso2J72ov6TyU="
-  },
-  {
-    "pname": "Avalonia.Themes.Fluent",
-    "version": "12.1.1",
-    "hash": "sha256-YnRV5nn276iYP7PfbX+u9K3xpD3RX4jN80K3rvHEbbQ="
-  },
-  {
-    "pname": "Avalonia.Win32",
-    "version": "12.1.1",
-    "hash": "sha256-4jzrk/5p3/WF6/ZyaI07TL4O4HM8NnjaHk71H7H6GUw="
-  },
-  {
-    "pname": "Avalonia.X11",
-    "version": "12.1.1",
-    "hash": "sha256-/D2+LG3fiOeKprFV82EMzNoKfxSXfh3pDvb+MzNl4Kg="
-  },
-  {
-    "pname": "coverlet.collector",
-    "version": "10.0.1",
-    "hash": "sha256-6nZ5qWvy1SPYM9SfYbZEdGGrErdnOPluZXgJJ/hiarw="
-  },
-  {
-    "pname": "FluentAssertions",
-    "version": "8.10.0",
-    "hash": "sha256-402BFKkp+vFPQX+UbYYYUy1/94/t2pUZxmt65BZOSWU="
-  },
-  {
-    "pname": "HarfBuzzSharp",
-    "version": "8.3.1.3",
-    "hash": "sha256-/+ZEhjpOs8B4tMPw3vDyuQqGGZHJEWvy3WaKMaDwmrU="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.Linux",
-    "version": "8.3.1.3",
-    "hash": "sha256-feWOna/8ncvmrq7CxnDczv1facV2poZV5R+OyCtocpU="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.macOS",
-    "version": "8.3.1.3",
-    "hash": "sha256-6WKsJ/jF9pHnaWcQvaezc5AV6flu3XsOxQs7i4BGYJs="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.WebAssembly",
-    "version": "8.3.1.3",
-    "hash": "sha256-arBiI82fXPjAqftqnG7Wc3BRzZ6+vKd7b58vQSWJVk0="
-  },
-  {
-    "pname": "HarfBuzzSharp.NativeAssets.Win32",
-    "version": "8.3.1.3",
-    "hash": "sha256-WNUQmLWVFSwBKT9x7UdhSz9T2FA7wibvwjuPew/3yUM="
-  },
-  {
-    "pname": "MicroCom.Runtime",
-    "version": "0.11.6",
-    "hash": "sha256-RTr200R3sZuyxi0XQ25ox2p1kVt5R1CbH/YBs21+eNg="
-  },
-  {
-    "pname": "Microsoft.ApplicationInsights",
-    "version": "2.23.0",
-    "hash": "sha256-5sf3bg7CZZjHseK+F3foOchEhmVeioePxMZVvS6Rjb0="
-  },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "6.0.0",
-    "hash": "sha256-49+H/iFwp+AfCICvWcqo9us4CzxApPKC37Q5Eqrw+JU="
-  },
-  {
-    "pname": "Microsoft.CodeCoverage",
-    "version": "17.12.0",
-    "hash": "sha256-lGjifppD0OBMBp28pjUfPipaeXg739n8cPhtHWoo5RE="
-  },
-  {
-    "pname": "Microsoft.NET.Test.Sdk",
-    "version": "17.12.0",
-    "hash": "sha256-DKFEbhh2wPzahNeHdEoFig8tZh/LEVrFc5+zpT43Btg="
-  },
-  {
-    "pname": "Microsoft.Testing.Extensions.Telemetry",
-    "version": "1.9.1",
-    "hash": "sha256-IlzmkqDCsiJlsbg2OQ/cTgs72dzUHYdAWv9jAbhTZWw="
-  },
-  {
-    "pname": "Microsoft.Testing.Extensions.TrxReport.Abstractions",
-    "version": "1.9.1",
-    "hash": "sha256-4nIRA7gBhjcYZqAPK06EM2OzlhBrCzVWmszCyEp0Eso="
-  },
-  {
-    "pname": "Microsoft.Testing.Platform",
-    "version": "1.9.1",
-    "hash": "sha256-3MemlXgL8sDuTwbzDPCroYRbxHafo2R4rEuHV59Xm3Y="
-  },
-  {
-    "pname": "Microsoft.Testing.Platform.MSBuild",
-    "version": "1.9.1",
-    "hash": "sha256-5lZwc0bDtmHey1dPJ5cT7A5G2E5Molk6EoVHm+7vxWc="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "17.12.0",
-    "hash": "sha256-3XBHBSuCxggAIlHXmKNQNlPqMqwFlM952Av6RrLw1/w="
-  },
-  {
-    "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "17.12.0",
-    "hash": "sha256-rf8Sh0fQq44Sneuvs64unkkIHg8kOjDGWE35j9iLx5I="
-  },
-  {
-    "pname": "Microsoft.Win32.Registry",
-    "version": "5.0.0",
-    "hash": "sha256-9kylPGfKZc58yFqNKa77stomcoNnMeERXozWJzDcUIA="
-  },
-  {
-    "pname": "Microsoft.Win32.SystemEvents",
-    "version": "10.0.3",
-    "hash": "sha256-yJ1uPiwzwCh+9cXLfYqwUrx+C4ZULeeuRqZhUQpZnVU="
-  },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.1",
-    "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
-  },
-  {
-    "pname": "ppy.SDL3-CS",
-    "version": "2026.1002.1",
-    "hash": "sha256-xUUBUf+2q/R52c9tNvMx/1OuP71MYzX0yobm4QSWNWg="
-  },
-  {
-    "pname": "SharpCompress",
-    "version": "0.50.1",
-    "hash": "sha256-ANjMgwZEExdGQYamVGVfMoaLAEXj5sL4G/LDnfgK0PM="
-  },
-  {
-    "pname": "SkiaSharp",
-    "version": "3.119.4",
-    "hash": "sha256-4ypEnTGUXAudFp61vGduHj9YmqtpiI5J1wP9wcOEwXY="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.Linux",
-    "version": "3.119.4",
-    "hash": "sha256-+uBVQFmxEH73iI5GwgvftUhAHvenpvc5GtT63HQy1Qo="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.macOS",
-    "version": "3.119.4",
-    "hash": "sha256-9/L1Oc5bujN6pKjW6sJcr1jL3RLt8/Mt3MmClOcwzyw="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.WebAssembly",
-    "version": "3.119.4",
-    "hash": "sha256-xLfsWBsFFpv5Qg79GIMi+5CM6YDfcg//oywNlB5Y3J0="
-  },
-  {
-    "pname": "SkiaSharp.NativeAssets.Win32",
-    "version": "3.119.4",
-    "hash": "sha256-WlaYsbTh/cn/6YaN9odNtfpp8hpN52unGgGlQum0M5E="
-  },
-  {
-    "pname": "System.Drawing.Common",
-    "version": "10.0.3",
-    "hash": "sha256-VBa9OED1frmgKN0RwWWOaSzWtxQsOSwJrbGsU34biOQ="
-  },
-  {
-    "pname": "System.Text.Json",
-    "version": "10.0.3",
-    "hash": "sha256-E1gPHMAuk2tR4cyScCfsSlDDerhlLAQCUZZMiByIk18="
-  },
-  {
-    "pname": "Tmds.DBus.Protocol",
-    "version": "0.94.1",
-    "hash": "sha256-T3HQasQOcl/7zxt5hT3ZMhhpWoTyPTb6/IX0d6TJWA8="
-  },
-  {
-    "pname": "Velopack",
-    "version": "1.2.0",
-    "hash": "sha256-uXoogUk4tY5KNMR+9uhLqj5Daw/JsfQXCJ8oyL5SIZM="
-  },
-  {
-    "pname": "xunit.analyzers",
-    "version": "1.27.0",
-    "hash": "sha256-RjwU14pgJI+Rp2vMYx/2BgniZ5rNCzow8495Re5hkU4="
-  },
-  {
-    "pname": "xunit.runner.visualstudio",
-    "version": "3.1.5",
-    "hash": "sha256-O5657884QGldszsEWQFCDRTXViFBmZ4GGC+4iU+usSQ="
-  },
-  {
-    "pname": "xunit.v3",
-    "version": "3.2.2",
-    "hash": "sha256-R6I/IJjyimqmLxVNng52Gn5if/Ccd3iiLjdU1fIBRUM="
-  },
-  {
-    "pname": "xunit.v3.assert",
-    "version": "3.2.2",
-    "hash": "sha256-w3darI8cwsPEoKIQW5exkNygGSTimog7i5nCIPt4e8Y="
-  },
-  {
-    "pname": "xunit.v3.common",
-    "version": "3.2.2",
-    "hash": "sha256-kOWWD94aUCCDozO+db8Fyw3hGwNHFDXDGsSK07xfEpA="
-  },
-  {
-    "pname": "xunit.v3.core.mtp-v1",
-    "version": "3.2.2",
-    "hash": "sha256-gX+ThEy/3ZI6HLQX+w7TAgCIEfSl/cYH2hyaGJWoYIM="
-  },
-  {
-    "pname": "xunit.v3.extensibility.core",
-    "version": "3.2.2",
-    "hash": "sha256-IoW/eGhwHJfi4KD9+J+XdhodSc46wz0c6L/oauVO61E="
-  },
-  {
-    "pname": "xunit.v3.mtp-v1",
-    "version": "3.2.2",
-    "hash": "sha256-xLTSJlR2Odqmac3DRTz7lQW6bAQyzuif/mmCHDN73CM="
-  },
-  {
-    "pname": "xunit.v3.runner.common",
-    "version": "3.2.2",
-    "hash": "sha256-mNTM8ubegG11egY55d/27oGDsPUwSxkyczjRbJ1Aweg="
-  },
-  {
-    "pname": "xunit.v3.runner.inproc.console",
-    "version": "3.2.2",
-    "hash": "sha256-G+3n7N4LU+5x/kpC+q7bZ+K1bGp4aLfj0/IEpB3zqJw="
-  }
-]
diff --git a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
index dfeca5c6f10e..eb618736d02b 100644
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
@@ -2,115 +2,96 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildDotnetModule,
-  desktopToDarwinBundle,
-  dotnetCorePackages,
+  bzip2,
+  cargo-tauri,
+  cmake,
+  dbus,
+  fetchPnpmDeps,
   flatpak,
-  glib,
-  libGL,
-  libxext,
-  libxi,
-  libxrandr,
+  glib-networking,
+  libayatana-appindicator,
   nix-update-script,
-  procps,
-  sdl3,
-  util-linux,
-  versionCheckHook,
-  which,
-  writableTmpDirAsHomeHook,
+  nodejs,
+  pkg-config,
+  pnpmConfigHook,
+  pnpm_10,
+  rustPlatform,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
   withFlatpak ? stdenv.hostPlatform.isLinux,
 }:
 
-buildDotnetModule (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quiver-launcher-unwrapped";
-  version = "3.5.1";
+  version = "4.2.0";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "tgeorgiadis";
     repo = "quiver-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nk/lVJyps2az8yLOqihZd0I44Hkrdl70+FSfSGTQSYI=";
+    hash = "sha256-HVyRBax5pBtlPDMalp8lNfxNIwrSd469NbAnrS5Y8X4=";
   };
 
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
-  dotnet-runtime = dotnetCorePackages.runtime_10_0;
-
-  projectFile = "QuiverLauncher.Desktop/QuiverLauncher.Desktop.csproj";
-  testProjectFile = "QuiverLauncher.Tests/QuiverLauncher.Tests.csproj";
-  nugetDeps = ./deps.json;
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
-
-  doCheck = stdenv.hostPlatform.isLinux;
-  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    # For test: HostGameSessionTests.Host_session_waits_for_remaining_children_and_preserves_literal_arguments
-    procps
-    util-linux
-  ];
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    cmake
+    nodejs
+    pkg-config
+    pnpmConfigHook
+    pnpm_10
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
 
-  disabledTests = [
-    # reads the .csproj files
-    "QuiverLauncher.Tests.ReleasePackagingTests.Project_references_velopack_and_does_not_copy_apps_json"
-    # runs dotnet publish on the desktop .csproj
-    "QuiverLauncher.Tests.ReleasePackagingTests.Publish_output_does_not_include_apps_json"
-    # reads upstream .github/workflows/dotnet-desktop.yml file
-    "QuiverLauncher.Tests.ReleasePackagingTests.Release_workflow_does_not_bundle_apps_json_in_platform_archives"
-    # copies /bin/sh to run a script
-    "QuiverLauncher.Tests.LinuxLauncherScriptTests.Linux_launch_and_shortcuts_use_saved_wrapper_natively"
-    # flaky: reads progress before Progress<T> has posted the last report
-    "QuiverLauncher.Tests.GameInstallationServiceSevenZipTests.InstallOrUpdateGameAsync_extracts_generated_solid_7z_and_reports_progress"
+  buildInputs = [
+    bzip2
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
+    glib-networking
+    libayatana-appindicator
+    webkitgtk_4_1
   ];
 
-  runtimeDeps =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      glib # needed by Linux_desktop_launcher_runs_the_game_with_literal_arguments_and_working_directory
-      libGL
-      libxext
-      libxi
-      libxrandr
-      sdl3
-    ]
-    ++ lib.optional withFlatpak flatpak;
+  cargoHash = "sha256-sQYIy5VxgJBfQPnOfXXBodlYuIJzMfsB3GpOgH9nuIU=";
 
-  executables = [ "QuiverLauncher" ];
-
-  makeWrapperArgs = [
-    "--set"
-    "QuiverLauncher_SKIP_UPDATES"
-    "1"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "--suffix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [
-      procps
-      util-linux
-      which
-    ])
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=install::tests::installs_the_app_in_a_real_disk_image"
+    "--skip=port_prepare::tests::picks_a_program_for_this_system_and_finds_a_renamed_appimage"
   ];
 
-  postInstall = ''
-    ln -sf ${lib.getLib sdl3}/lib/libSDL3${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/${finalAttrs.pname}
+  postCheck = ''
+    pnpm test
+  '';
 
-    install -Dm644 packaging/flatpak/io.github.tgeorgiadis.QuiverLauncher.desktop -t $out/share/applications
-    install -Dm644 packaging/flatpak/io.github.tgeorgiadis.QuiverLauncher.metainfo.xml -t $out/share/metainfo
-    install -Dm644 Assets/quiver-icon.png $out/share/icons/hicolor/256x256/apps/io.github.tgeorgiadis.QuiverLauncher.png
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    rm -r $out/share/applications $out/share/icons
+    install -Dm644 apps/launcher/flatpak/com.quiverlauncher.QuiverLauncher.desktop -t $out/share/applications
+    install -Dm644 apps/launcher/flatpak/com.quiverlauncher.QuiverLauncher.metainfo.xml -t $out/share/metainfo
+    install -Dm644 apps/launcher/src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/com.quiverlauncher.QuiverLauncher.png
+    install -Dm644 apps/launcher/src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/com.quiverlauncher.QuiverLauncher.png
+    install -Dm644 apps/launcher/src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/com.quiverlauncher.QuiverLauncher.png
+  '';
 
-    substituteInPlace $out/share/applications/io.github.tgeorgiadis.QuiverLauncher.desktop \
-      --replace-fail "Exec=quiver-launcher" "Exec=QuiverLauncher"
+  preFixup = lib.optionalString withFlatpak ''
+    gappsWrapperArgs+=(
+      --suffix PATH : ${lib.makeBinPath [ flatpak ]}
+    )
   '';
 
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    writableTmpDirAsHomeHook
-  ];
-  versionCheckProgramArg = "--help";
-  versionCheckKeepEnvironment = [ "HOME" ];
+  __darwinAllowLocalNetworking = true;
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoRoot = "apps/launcher/src-tauri";
+  checkType = "debug";
+  dontUseCmakeConfigure = true;
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 5;
+    hash = "sha256-3Jxq6fdpfG5r5tExEgBpKxYRhiJVIOHdQHbzTxU20T8=";
+    pnpm = pnpm_10;
+  };
 
   passthru.updateScript = nix-update-script { };
 
@@ -129,9 +110,14 @@ buildDotnetModule (finalAttrs: {
     '';
     homepage = "https://quiverlauncher.com";
     changelog = "https://github.com/tgeorgiadis/quiver-launcher/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
+    license =
+      with lib.licenses;
+      AND [
+        bsl11
+        unfreeRedistributable
+      ];
     maintainers = with lib.maintainers; [ keenanweaver ];
     platforms = lib.platforms.unix;
-    mainProgram = "QuiverLauncher";
+    mainProgram = "quiver-launcher";
   };
 })
