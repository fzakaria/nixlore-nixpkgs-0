From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mediathekarr: init at 1.0-beta.9
Date: Sun, 23 Nov 2025 22:00:10 +0000
Message-ID: <464398.patch.326bfd9a4037@nixpkgs.nixlore.dev>
In-Reply-To: <464398@nixpkgs.nixlore.dev>
References: <464398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464398/commits/326bfd9a4037d3d91181b41cc21a6785800f1372
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediathekarr/deps.json   |  92 ++++++++++++++++++++
 pkgs/by-name/me/mediathekarr/package.nix | 102 +++++++++++++++++++++++
 2 files changed, 194 insertions(+)
 create mode 100644 pkgs/by-name/me/mediathekarr/deps.json
 create mode 100644 pkgs/by-name/me/mediathekarr/package.nix

diff --git a/pkgs/by-name/me/mediathekarr/deps.json b/pkgs/by-name/me/mediathekarr/deps.json
new file mode 100644
index 000000000000..a8dae2f0e9b5
--- /dev/null
+++ b/pkgs/by-name/me/mediathekarr/deps.json
@@ -0,0 +1,92 @@
+[
+  {
+    "pname": "Microsoft.AspNetCore.App.Runtime.linux-x64",
+    "version": "9.0.10",
+    "hash": "sha256-AqoG3JWR88xgdSoVpzs6DldX+b0JtVtLJerYH4yOPvo="
+  },
+  {
+    "pname": "Microsoft.AspNetCore.OpenApi",
+    "version": "9.0.0",
+    "hash": "sha256-VnYIpM80bWOzps06r/x0dgVF9U89vzkkXeYT2hJfBPs="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration",
+    "version": "9.0.0",
+    "hash": "sha256-uBLeb4z60y8z7NelHs9uT3cLD6wODkdwyfJm6/YZLDM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "9.0.0",
+    "hash": "sha256-xtG2USC9Qm0f2Nn6jkcklpyEDT3hcEZOxOwTc0ep7uc="
+  },
+  {
+    "pname": "Microsoft.Extensions.Configuration.Binder",
+    "version": "9.0.0",
+    "hash": "sha256-6ajYWcNOQX2WqftgnoUmVtyvC1kkPOtTCif4AiKEffU="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection",
+    "version": "9.0.0",
+    "hash": "sha256-dAH52PPlTLn7X+1aI/7npdrDzMEFPMXRv4isV1a+14k="
+  },
+  {
+    "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
+    "version": "9.0.0",
+    "hash": "sha256-CncVwkKZ5CsIG2O0+OM9qXuYXh3p6UGyueTHSLDVL+c="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging",
+    "version": "9.0.0",
+    "hash": "sha256-kR16c+N8nQrWeYLajqnXPg7RiXjZMSFLnKLEs4VfjcM="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Abstractions",
+    "version": "9.0.0",
+    "hash": "sha256-iBTs9twjWXFeERt4CErkIIcoJZU1jrd1RWCI8V5j7KU="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Configuration",
+    "version": "9.0.0",
+    "hash": "sha256-ysPjBq64p6JM4EmeVndryXnhLWHYYszzlVpPxRWkUkw="
+  },
+  {
+    "pname": "Microsoft.Extensions.Logging.Console",
+    "version": "9.0.0",
+    "hash": "sha256-N2t9EUdlS6ippD4Z04qUUyBuQ4tKSR/8TpmKScb5zRw="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "9.0.0",
+    "hash": "sha256-DT5euAQY/ItB5LPI8WIp6Dnd0lSvBRP35vFkOXC68ck="
+  },
+  {
+    "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
+    "version": "9.0.0",
+    "hash": "sha256-r1Z3sEVSIjeH2UKj+KMj86har68g/zybSqoSjESBcoA="
+  },
+  {
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "9.0.0",
+    "hash": "sha256-ZNLusK1CRuq5BZYZMDqaz04PIKScE2Z7sS2tehU7EJs="
+  },
+  {
+    "pname": "Microsoft.NETCore.App.Runtime.linux-x64",
+    "version": "9.0.10",
+    "hash": "sha256-9e/kzJt6VtiVjvdkw1u+wR9bmV/OVQ29ZrZKoGC6lYM="
+  },
+  {
+    "pname": "Microsoft.OpenApi",
+    "version": "1.6.17",
+    "hash": "sha256-Wx9PwlEJPNMq1kp59nJJnLHQ+yNhqCTudcokmlP+tSk="
+  },
+  {
+    "pname": "Newtonsoft.Json",
+    "version": "13.0.3",
+    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+  },
+  {
+    "pname": "Scalar.AspNetCore",
+    "version": "1.2.44",
+    "hash": "sha256-xOy4sKXBXs2D2Jsq9vFi4TBb7AYrlD2QPwYoWa5naLs="
+  }
+]
diff --git a/pkgs/by-name/me/mediathekarr/package.nix b/pkgs/by-name/me/mediathekarr/package.nix
new file mode 100644
index 000000000000..73da6bbe32da
--- /dev/null
+++ b/pkgs/by-name/me/mediathekarr/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  stdenvNoCC,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  mkvtoolnix-cli,
+  which,
+  nix-update-script,
+}:
+
+let
+  rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
+in
+buildDotnetModule rec {
+  pname = "mediathekarr";
+  version = "1.0-beta.9";
+
+  src = fetchFromGitHub {
+    owner = "PCJones";
+    repo = "MediathekArr";
+    rev = "8868c2b4bd2cc13b694418d64f5c42480b90ec9d";
+    hash = "sha256-YsbgdP12pUep1okgvFeooj3VWhbfutp0gG4Nyf4Qjs8=";
+  };
+
+  projectFile = [
+    "MediathekArr/MediathekArrDownloader.csproj"
+    "MediathekArrServer/MediathekArrServer.csproj"
+  ];
+  nugetDeps = ./deps.json;
+
+  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_9_0;
+
+  makeWrapperArgs = [
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        mkvtoolnix-cli
+        which
+      ]
+    }"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    dotnet publish MediathekArr/MediathekArrDownloader.csproj \
+       -p:ContinuousIntegrationBuild=true \
+       -p:Deterministic=true \
+       -p:OverwriteReadOnlyFiles=true \
+       --output "$out/lib/mediathekarr-downloader" \
+       --configuration Release \
+       --no-restore \
+       --no-build \
+       --runtime ${rid} \
+       --no-self-contained \
+       -p:PublishTrimmed=false \
+       -p:UseAppHost=true
+
+
+    dotnet publish MediathekArrServer/MediathekArrServer.csproj \
+       -p:ContinuousIntegrationBuild=true \
+       -p:Deterministic=true \
+       -p:OverwriteReadOnlyFiles=true \
+       --output "$out/lib/mediathekarr-server" \
+       --configuration Release \
+       --no-restore \
+       --no-build \
+       --runtime ${rid} \
+       --no-self-contained \
+       -p:PublishTrimmed=false \
+       -p:UseAppHost=true
+
+    runHook postInstall
+  '';
+
+  dontDotnetFixup = true;
+
+  fixupPhase = ''
+    runHook preFixup
+
+    wrapDotnetProgram "$out/lib/mediathekarr-server/MediathekArrServer" "$out/bin/MediathekArrServer"
+    wrapDotnetProgram "$out/lib/mediathekarr-downloader/MediathekArrDownloader" "$out/bin/MediathekArrDownloader"
+
+    runHook postFixup
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Integrate ARD&ZDF Mediathek in Prowlarr, Sonarr and Radarr";
+    homepage = "https://github.com/PCJones/MediathekArr";
+    changelog = "https://github.com/PCJones/MediathekArr/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      tmarkus
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
