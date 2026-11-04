From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roslyn-ls: 5.13.0-1.26513.11 -> 5.13.0-1.26519.8
Date: Wed, 04 Nov 2026 11:46:01 +0000
Message-ID: <583161.patch.c0aed8e77846@nixpkgs.nixlore.dev>
In-Reply-To: <583161@nixpkgs.nixlore.dev>
References: <583161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583161/commits/c0aed8e7784680a26d5f043436f09484beb40c90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roslyn-ls/deps.json   | 18 +++++++++---------
 pkgs/by-name/ro/roslyn-ls/package.nix |  6 +++---
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
index b1e08a12e17d..1997bfe2c491 100644
--- a/pkgs/by-name/ro/roslyn-ls/deps.json
+++ b/pkgs/by-name/ro/roslyn-ls/deps.json
@@ -127,21 +127,21 @@
   },
   {
     "pname": "Microsoft.DotNet.Arcade.Sdk",
-    "version": "12.0.0-beta.26505.2",
-    "hash": "sha256-7upVainmEk2roeZTrH9iN3sf/5vHhfs092maWvUK2v8=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/12.0.0-beta.26505.2/microsoft.dotnet.arcade.sdk.12.0.0-beta.26505.2.nupkg"
+    "version": "11.0.0-beta.26514.2",
+    "hash": "sha256-hy9UlRRyWNPrR2NFkCf/aE8RNaoQW7sahjw93PyG5UM=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/11.0.0-beta.26514.2/microsoft.dotnet.arcade.sdk.11.0.0-beta.26514.2.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.Helix.JobMonitor",
-    "version": "12.0.0-beta.26505.2",
-    "hash": "sha256-vF5GLeMMiSMd9e0mg6Vi8u1FaxfRWtIEBm5/zn1xst8=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/12.0.0-beta.26505.2/microsoft.dotnet.helix.jobmonitor.12.0.0-beta.26505.2.nupkg"
+    "version": "11.0.0-beta.26514.2",
+    "hash": "sha256-/NsFp1rFENazEdjM0WM408bxU2ZgmdoIw6wdCMIq4ZA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/11.0.0-beta.26514.2/microsoft.dotnet.helix.jobmonitor.11.0.0-beta.26514.2.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.XliffTasks",
-    "version": "12.0.0-beta.26505.2",
-    "hash": "sha256-oiTi8Xz8ULCLkkgFymQEs1OQOz2Vz2jAOt4ZDrFsS4E=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/12.0.0-beta.26505.2/microsoft.dotnet.xlifftasks.12.0.0-beta.26505.2.nupkg"
+    "version": "11.0.0-beta.26514.2",
+    "hash": "sha256-zNoVbHQazZhRmogYy3JhNKmBnf9U7iFvPCnXP+dawvU=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/11.0.0-beta.26514.2/microsoft.dotnet.xlifftasks.11.0.0-beta.26514.2.nupkg"
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index bf90bb01811d..e06c22f04197 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -38,18 +38,18 @@ in
 buildDotnetModule (finalAttrs: {
   inherit pname dotnet-sdk dotnet-runtime;
 
-  vsVersion = "11.5.15-prerelease";
+  vsVersion = "11.7.18-prerelease";
   src = fetchFromGitHub {
     owner = "dotnet";
     repo = "roslyn";
     rev = "VSCode-CSharp-${finalAttrs.vsVersion}";
-    hash = "sha256-I3wouq/VVUyuq/lsCfQuokTKkD2JsVUVcllQHjbnDvY=";
+    hash = "sha256-/PJyAz/ZabfdauJan8U6SSplkiLHgkuLmItOEr4oxgA=";
   };
 
   # versioned independently from vscode-csharp
   # "roslyn" in here:
   # https://github.com/dotnet/vscode-csharp/blob/main/package.json
-  version = "5.13.0-1.26513.11";
+  version = "5.13.0-1.26519.8";
   projectFile = "src/LanguageServer/${project}/${project}.csproj";
   useDotnetFromEnv = true;
   nugetDeps = ./deps.json;
