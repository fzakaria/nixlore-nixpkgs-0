From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roslyn-ls: 5.13.0-1.26519.8 -> 5.14.0-1.26561.8
Date: Mon, 16 Nov 2026 14:11:04 +0000
Message-ID: <589040.patch.d6a06220b7e5@nixpkgs.nixlore.dev>
In-Reply-To: <589040@nixpkgs.nixlore.dev>
References: <589040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589040/commits/d6a06220b7e52a95f11be45b6b87d6d2d1bb59fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roslyn-ls/deps.json   | 86 ++++++++++++++-------------
 pkgs/by-name/ro/roslyn-ls/package.nix |  6 +-
 2 files changed, 49 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
index 1997bfe2c491..35f223293a37 100644
--- a/pkgs/by-name/ro/roslyn-ls/deps.json
+++ b/pkgs/by-name/ro/roslyn-ls/deps.json
@@ -7,15 +7,15 @@
   },
   {
     "pname": "ICSharpCode.Decompiler",
-    "version": "9.1.0.7988",
-    "hash": "sha256-zPLgLNO4cCrtN9BR9x6X+W0MNkQ71nADIopOC1VBhAQ=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/icsharpcode.decompiler/9.1.0.7988/icsharpcode.decompiler.9.1.0.7988.nupkg"
+    "version": "11.2.0.10050",
+    "hash": "sha256-4pAAQo21NPg0uwdLeVoXjvId7OZSUF8dBdQxDKX0izs=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/icsharpcode.decompiler/11.2.0.10050/icsharpcode.decompiler.11.2.0.10050.nupkg"
   },
   {
     "pname": "MessagePack",
-    "version": "2.5.302",
-    "hash": "sha256-Dx/ofFClAvm+7NhI4k1OjNMIYAksRJcnFtmP0wPrgZ0=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack/2.5.302/messagepack.2.5.302.nupkg"
+    "version": "2.5.303",
+    "hash": "sha256-GayjEcVaaipB9aFOx+GDT9IHui0bIs9/dhHThkU+Cc0=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack/2.5.303/messagepack.2.5.303.nupkg"
   },
   {
     "pname": "MessagePack.Annotations",
@@ -23,6 +23,12 @@
     "hash": "sha256-4RIgRR1NctocYHAqzVqjEG/Xw/qNev/d4erkUNQHVbI=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack.annotations/2.5.302/messagepack.annotations.2.5.302.nupkg"
   },
+  {
+    "pname": "MessagePack.Annotations",
+    "version": "2.5.303",
+    "hash": "sha256-yjdhUaF6Rn/DjFACdXt5SxLrmUKnUK4DcnUNZLQqYh0=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/messagepack.annotations/2.5.303/messagepack.annotations.2.5.303.nupkg"
+  },
   {
     "pname": "MessagePackAnalyzer",
     "version": "2.5.124",
@@ -85,9 +91,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
-    "version": "5.13.0-1.26511.1",
-    "hash": "sha256-Dm0GyTKmSVNPRtURt/vuRS//ZwPYAWeuvCo0p3dVfmE=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.13.0-1.26511.1/microsoft.codeanalysis.bannedapianalyzers.5.13.0-1.26511.1.nupkg"
+    "version": "5.13.0-1.26516.4",
+    "hash": "sha256-lJq5vk3Fjvh5P05U578grss0na26rdSMqfV+Yw5can0=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.13.0-1.26516.4/microsoft.codeanalysis.bannedapianalyzers.5.13.0-1.26516.4.nupkg"
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
@@ -109,9 +115,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.PublicApiAnalyzers",
-    "version": "5.13.0-1.26511.1",
-    "hash": "sha256-w3HM9+2y22W3zrl4cwl3+/Vxwh99D3kSxWep0eqUOqA=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.13.0-1.26511.1/microsoft.codeanalysis.publicapianalyzers.5.13.0-1.26511.1.nupkg"
+    "version": "5.13.0-1.26516.4",
+    "hash": "sha256-Y293HrtKiYSShui7R10akVTBXayQ+TzwwvneLgiRESE=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.13.0-1.26516.4/microsoft.codeanalysis.publicapianalyzers.5.13.0-1.26516.4.nupkg"
   },
   {
     "pname": "Microsoft.CSharp",
@@ -127,21 +133,21 @@
   },
   {
     "pname": "Microsoft.DotNet.Arcade.Sdk",
-    "version": "11.0.0-beta.26514.2",
-    "hash": "sha256-hy9UlRRyWNPrR2NFkCf/aE8RNaoQW7sahjw93PyG5UM=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/11.0.0-beta.26514.2/microsoft.dotnet.arcade.sdk.11.0.0-beta.26514.2.nupkg"
+    "version": "11.0.0-beta.26560.10",
+    "hash": "sha256-w6cAfJDJfCUkyCm75KYMl9UhMWiRGBEw5wPzA6WJQFc=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/11.0.0-beta.26560.10/microsoft.dotnet.arcade.sdk.11.0.0-beta.26560.10.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.Helix.JobMonitor",
-    "version": "11.0.0-beta.26514.2",
-    "hash": "sha256-/NsFp1rFENazEdjM0WM408bxU2ZgmdoIw6wdCMIq4ZA=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/11.0.0-beta.26514.2/microsoft.dotnet.helix.jobmonitor.11.0.0-beta.26514.2.nupkg"
+    "version": "11.0.0-beta.26560.10",
+    "hash": "sha256-VfeV4ncy+w4NsGVbiWrHUkpQ46bLcu1O8QKgzMiNYck=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/11.0.0-beta.26560.10/microsoft.dotnet.helix.jobmonitor.11.0.0-beta.26560.10.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.XliffTasks",
-    "version": "11.0.0-beta.26514.2",
-    "hash": "sha256-zNoVbHQazZhRmogYy3JhNKmBnf9U7iFvPCnXP+dawvU=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/11.0.0-beta.26514.2/microsoft.dotnet.xlifftasks.11.0.0-beta.26514.2.nupkg"
+    "version": "11.0.0-beta.26560.10",
+    "hash": "sha256-x+ewex9aghyicggimeI9XA6KtXrbHdn5iP/++KB35vM=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/11.0.0-beta.26560.10/microsoft.dotnet.xlifftasks.11.0.0-beta.26560.10.nupkg"
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -296,14 +302,14 @@
   {
     "pname": "Microsoft.VisualStudio.Composition",
     "version": "18.9.89",
-    "hash": "sha256-QdDeKbnZMTixisD6fMn+i3d5U/q4fN+EJqoLcOUEjVU=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition/18.9.89/microsoft.visualstudio.composition.18.9.89.nupkg"
+    "hash": "sha256-ZyEBGx9z+NpwMEbOzkA2vlJ1ATDlcDgOAOI2p/f3YCE=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.composition/18.9.89/microsoft.visualstudio.composition.18.9.89.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Composition.Analyzers",
     "version": "18.9.89",
-    "hash": "sha256-Z/tlhTnoxORvCQGw0/dkqxGRyDLsf1J27XRJQwsxYJY=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition.analyzers/18.9.89/microsoft.visualstudio.composition.analyzers.18.9.89.nupkg"
+    "hash": "sha256-xWV8Ow0H1/4b3iNnXNJzomB3373fjVq4AEDvjgGxUSw=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.composition.analyzers/18.9.89/microsoft.visualstudio.composition.analyzers.18.9.89.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Debugger.Contracts",
@@ -332,8 +338,8 @@
   {
     "pname": "Microsoft.VisualStudio.Telemetry",
     "version": "18.3.193",
-    "hash": "sha256-GgJevUOGi0g7tPhUcYkfbq4vzJ+CkA0aCh1PkVuX+eQ=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.telemetry/18.3.193/microsoft.visualstudio.telemetry.18.3.193.nupkg"
+    "hash": "sha256-bgSyK6bf7W2P4KVYjTrAylhjHEBSnj1M5eIvZU3iyS4=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.telemetry/18.3.193/microsoft.visualstudio.telemetry.18.3.193.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Threading",
@@ -368,14 +374,14 @@
   {
     "pname": "Microsoft.VisualStudio.Utilities.Internal",
     "version": "16.3.170",
-    "hash": "sha256-lU5ofA47F9fOppQL5DcrDqaGm2gxBzxWsIWtr8xEpEk=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.utilities.internal/16.3.170/microsoft.visualstudio.utilities.internal.16.3.170.nupkg"
+    "hash": "sha256-+Saum7ENwXpyGza7af8mUbhUCEfAbIirrCXzygLYhNE=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.utilities.internal/16.3.170/microsoft.visualstudio.utilities.internal.16.3.170.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Validation",
     "version": "18.7.19",
-    "hash": "sha256-A6couu8d+sCzUnrC1uSTLjN6K/h6jtswflQ075y2PRQ=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.validation/18.7.19/microsoft.visualstudio.validation.18.7.19.nupkg"
+    "hash": "sha256-R++jhar/oTykLKizfZ4TNsyjI0syAMjXgFBh98hiNHs=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.validation/18.7.19/microsoft.visualstudio.validation.18.7.19.nupkg"
   },
   {
     "pname": "Microsoft.Win32.Registry",
@@ -463,9 +469,9 @@
   },
   {
     "pname": "NuGet.Versioning",
-    "version": "8.0.0-rc.48205",
-    "hash": "sha256-pDIUsNFEhZlcWQnAzVJsiGXohhNUOIcaGhFrHqWDFBw=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.0.0-rc.48205/nuget.versioning.8.0.0-rc.48205.nupkg"
+    "version": "8.2.0-rc.6111",
+    "hash": "sha256-4W/ZjbuVybrLFTzlqR+Zm8DAr08RvYjRXGBzsRbblHI=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.2.0-rc.6111/nuget.versioning.8.2.0-rc.6111.nupkg"
   },
   {
     "pname": "PolyType",
@@ -481,9 +487,9 @@
   },
   {
     "pname": "Roslyn.Diagnostics.Analyzers",
-    "version": "5.13.0-1.26511.1",
-    "hash": "sha256-L2i72oEAidtUKdBNtduzZ+bYEp9LtbWC+327RBoHsig=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.13.0-1.26511.1/roslyn.diagnostics.analyzers.5.13.0-1.26511.1.nupkg"
+    "version": "5.13.0-1.26516.4",
+    "hash": "sha256-jWcKj8IbVV56+EHmF025Zapl3qGHQXQome+LnPt3e4I=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.13.0-1.26516.4/roslyn.diagnostics.analyzers.5.13.0-1.26516.4.nupkg"
   },
   {
     "pname": "SQLitePCLRaw.bundle_green",
@@ -715,9 +721,9 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.10",
-    "hash": "sha256-wkOQUOTzvVWfKXgXn70uCBXGc6Tug9ocuqC62Nz/a28=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.security.cryptography.pkcs/10.0.10/system.security.cryptography.pkcs.10.0.10.nupkg"
+    "version": "10.0.13",
+    "hash": "sha256-VO0kV46tNLW1DSWQhCQ0MvEXM+J1S4sZbnmdNBjTBKc=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.security.cryptography.pkcs/10.0.13/system.security.cryptography.pkcs.10.0.13.nupkg"
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index e06c22f04197..b5b68ef0d8a5 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -38,18 +38,18 @@ in
 buildDotnetModule (finalAttrs: {
   inherit pname dotnet-sdk dotnet-runtime;
 
-  vsVersion = "11.7.18-prerelease";
+  vsVersion = "11.9.41-prerelease";
   src = fetchFromGitHub {
     owner = "dotnet";
     repo = "roslyn";
     rev = "VSCode-CSharp-${finalAttrs.vsVersion}";
-    hash = "sha256-/PJyAz/ZabfdauJan8U6SSplkiLHgkuLmItOEr4oxgA=";
+    hash = "sha256-1mBgW5EWGJpND57lQ/5XqTevsgno3dIBRJWr4zLTMzM=";
   };
 
   # versioned independently from vscode-csharp
   # "roslyn" in here:
   # https://github.com/dotnet/vscode-csharp/blob/main/package.json
-  version = "5.13.0-1.26519.8";
+  version = "5.14.0-1.26561.8";
   projectFile = "src/LanguageServer/${project}/${project}.csproj";
   useDotnetFromEnv = true;
   nugetDeps = ./deps.json;
