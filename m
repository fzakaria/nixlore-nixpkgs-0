From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roslyn-ls: 5.12.0-1.26475.2 -> 5.13.0-1.26513.11
Date: Fri, 23 Oct 2026 14:26:57 +0000
Message-ID: <577896.patch.31e4f3245877@nixpkgs.nixlore.dev>
In-Reply-To: <577896@nixpkgs.nixlore.dev>
References: <577896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577896/commits/31e4f3245877902c9fd290a2762f0ed8388f0315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roslyn-ls/deps.json   | 174 ++++++++++----------------
 pkgs/by-name/ro/roslyn-ls/package.nix |   6 +-
 2 files changed, 72 insertions(+), 108 deletions(-)

diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
index 05c18466f8a0..b1e08a12e17d 100644
--- a/pkgs/by-name/ro/roslyn-ls/deps.json
+++ b/pkgs/by-name/ro/roslyn-ls/deps.json
@@ -85,9 +85,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
-    "version": "5.12.0-1.26465.4",
-    "hash": "sha256-PQecBAr2ZbrPRMmQDcC2l/uXW+N1jqfqF7dpE4oNPcs=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.12.0-1.26465.4/microsoft.codeanalysis.bannedapianalyzers.5.12.0-1.26465.4.nupkg"
+    "version": "5.13.0-1.26511.1",
+    "hash": "sha256-Dm0GyTKmSVNPRtURt/vuRS//ZwPYAWeuvCo0p3dVfmE=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.13.0-1.26511.1/microsoft.codeanalysis.bannedapianalyzers.5.13.0-1.26511.1.nupkg"
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
@@ -109,9 +109,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.PublicApiAnalyzers",
-    "version": "5.12.0-1.26465.4",
-    "hash": "sha256-/XY8/Q/mVZeA4FaH/8E2Xi9PAui2AjDmqtK6gYEra2c=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.12.0-1.26465.4/microsoft.codeanalysis.publicapianalyzers.5.12.0-1.26465.4.nupkg"
+    "version": "5.13.0-1.26511.1",
+    "hash": "sha256-w3HM9+2y22W3zrl4cwl3+/Vxwh99D3kSxWep0eqUOqA=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.13.0-1.26511.1/microsoft.codeanalysis.publicapianalyzers.5.13.0-1.26511.1.nupkg"
   },
   {
     "pname": "Microsoft.CSharp",
@@ -127,21 +127,21 @@
   },
   {
     "pname": "Microsoft.DotNet.Arcade.Sdk",
-    "version": "12.0.0-beta.26474.1",
-    "hash": "sha256-tbDOIt4R/tLjOnZQ4xjYneT0WRlwMdbwmbd91QLPfKQ=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/12.0.0-beta.26474.1/microsoft.dotnet.arcade.sdk.12.0.0-beta.26474.1.nupkg"
+    "version": "12.0.0-beta.26505.2",
+    "hash": "sha256-7upVainmEk2roeZTrH9iN3sf/5vHhfs092maWvUK2v8=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/12.0.0-beta.26505.2/microsoft.dotnet.arcade.sdk.12.0.0-beta.26505.2.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.Helix.JobMonitor",
-    "version": "12.0.0-beta.26474.1",
-    "hash": "sha256-gmBUAPZGqbhp9l9nIdZrik7mVAiioFG3img5Isyi4QI=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/12.0.0-beta.26474.1/microsoft.dotnet.helix.jobmonitor.12.0.0-beta.26474.1.nupkg"
+    "version": "12.0.0-beta.26505.2",
+    "hash": "sha256-vF5GLeMMiSMd9e0mg6Vi8u1FaxfRWtIEBm5/zn1xst8=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/12.0.0-beta.26505.2/microsoft.dotnet.helix.jobmonitor.12.0.0-beta.26505.2.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.XliffTasks",
-    "version": "12.0.0-beta.26474.1",
-    "hash": "sha256-+mKA8uGDsUoIVIVWjEDChbjANy9hnDsHNmK3ZZqvBJk=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/12.0.0-beta.26474.1/microsoft.dotnet.xlifftasks.12.0.0-beta.26474.1.nupkg"
+    "version": "12.0.0-beta.26505.2",
+    "hash": "sha256-oiTi8Xz8ULCLkkgFymQEs1OQOz2Vz2jAOt4ZDrFsS4E=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/12.0.0-beta.26505.2/microsoft.dotnet.xlifftasks.12.0.0-beta.26505.2.nupkg"
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -233,12 +233,6 @@
     "hash": "sha256-H2Qw8x47WyFOd/VmgRmGMc+uXySgUv68UISgK8Frsjw=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.net.stringtools/17.6.3/microsoft.net.stringtools.17.6.3.nupkg"
   },
-  {
-    "pname": "Microsoft.NET.StringTools",
-    "version": "18.4.0",
-    "hash": "sha256-uyHzUxlqdLe1QnDp4LNeANJcrSm/9zuxQyVcjUZNyAM=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.net.stringtools/18.4.0/microsoft.net.stringtools.18.4.0.nupkg"
-  },
   {
     "pname": "Microsoft.NET.StringTools",
     "version": "18.7.1",
@@ -265,15 +259,9 @@
   },
   {
     "pname": "Microsoft.ServiceHub.Analyzers",
-    "version": "4.10.147",
-    "hash": "sha256-bVTuGrV50iKgO2ANvOctFXn+AGdxUxErx6bz1o66yqM=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.analyzers/4.10.147/microsoft.servicehub.analyzers.4.10.147.nupkg"
-  },
-  {
-    "pname": "Microsoft.ServiceHub.Analyzers",
-    "version": "4.11.154",
-    "hash": "sha256-camczhx+6Wnex/tQqMsk1KYw1/NWlj2eiLEur2X857s=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.analyzers/4.11.154/microsoft.servicehub.analyzers.4.11.154.nupkg"
+    "version": "4.11.156",
+    "hash": "sha256-2GGRgH8bQJMPVIxIT03vFmKw4GfPJ2k2b/7IoOWB2yc=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.analyzers/4.11.156/microsoft.servicehub.analyzers.4.11.156.nupkg"
   },
   {
     "pname": "Microsoft.ServiceHub.Client",
@@ -283,9 +271,15 @@
   },
   {
     "pname": "Microsoft.ServiceHub.Framework",
-    "version": "4.11.154",
-    "hash": "sha256-voD6TorX+yk7y6OdMsx+FTBd+8sV2QehKz2aCK/7epk=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.framework/4.11.154/microsoft.servicehub.framework.4.11.154.nupkg"
+    "version": "4.11.156",
+    "hash": "sha256-wxxkDhIXYny19ClsbeoZcITv6dNF+4IouMerHiVYJIE=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.servicehub.framework/4.11.156/microsoft.servicehub.framework.4.11.156.nupkg"
+  },
+  {
+    "pname": "Microsoft.Testing.Platform.ServerMode.Client.Sources",
+    "version": "2.5.0-preview.26452.10",
+    "hash": "sha256-BQVQZljDEds68+BwsY+GP4mr8p1WjIL6r4Ojyaje0Js=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.testing.platform.servermode.client.sources/2.5.0-preview.26452.10/microsoft.testing.platform.servermode.client.sources.2.5.0-preview.26452.10.nupkg"
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
@@ -301,21 +295,21 @@
   },
   {
     "pname": "Microsoft.VisualStudio.Composition",
-    "version": "18.9.52",
-    "hash": "sha256-+3jMjZOFxEYGiOoyImxUzLQGlHnFzSAKKiI9wvB0mRQ=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition/18.9.52/microsoft.visualstudio.composition.18.9.52.nupkg"
+    "version": "18.9.89",
+    "hash": "sha256-QdDeKbnZMTixisD6fMn+i3d5U/q4fN+EJqoLcOUEjVU=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition/18.9.89/microsoft.visualstudio.composition.18.9.89.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Composition.Analyzers",
-    "version": "18.9.52",
-    "hash": "sha256-kO29PEcrXUjSSXkmdRN9ebgxXxuW+XclrzglTO4nLD0=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition.analyzers/18.9.52/microsoft.visualstudio.composition.analyzers.18.9.52.nupkg"
+    "version": "18.9.89",
+    "hash": "sha256-Z/tlhTnoxORvCQGw0/dkqxGRyDLsf1J27XRJQwsxYJY=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.composition.analyzers/18.9.89/microsoft.visualstudio.composition.analyzers.18.9.89.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Debugger.Contracts",
-    "version": "18.3.0-beta.26380.1",
-    "hash": "sha256-dIV9kJ0zttKmDFKEwi4YHJnx6255LS++k6KPSA3tAg0=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/3c18fd2c-cc7c-4cef-8ed7-20227ab3275b/nuget/v3/flat2/microsoft.visualstudio.debugger.contracts/18.3.0-beta.26380.1/microsoft.visualstudio.debugger.contracts.18.3.0-beta.26380.1.nupkg"
+    "version": "18.3.0-beta.26461.1",
+    "hash": "sha256-Px/5eYBO30xpyDa8Yyl5Z5+VIhC8Zzn/pRjCr9nlWBU=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/3c18fd2c-cc7c-4cef-8ed7-20227ab3275b/nuget/v3/flat2/microsoft.visualstudio.debugger.contracts/18.3.0-beta.26461.1/microsoft.visualstudio.debugger.contracts.18.3.0-beta.26461.1.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.RemoteControl",
@@ -325,9 +319,9 @@
   },
   {
     "pname": "Microsoft.VisualStudio.RpcContracts",
-    "version": "18.9.918",
-    "hash": "sha256-SWwMnUTaYExNamxfeh2C4eZnQZJRikR9s3C3OkLDazU=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.rpccontracts/18.9.918/microsoft.visualstudio.rpccontracts.18.9.918.nupkg"
+    "version": "18.12.772",
+    "hash": "sha256-DmIaCmH7/JkPpKf0/nNVomLWrNX6CQhZdyikGLCGOnQ=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.rpccontracts/18.12.772/microsoft.visualstudio.rpccontracts.18.12.772.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.SolutionPersistence",
@@ -337,21 +331,21 @@
   },
   {
     "pname": "Microsoft.VisualStudio.Telemetry",
-    "version": "18.3.124",
-    "hash": "sha256-/JRSlzQ94XVXOEBAbI1kagq+hROmQJw1rd0oUzQkN0M=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.telemetry/18.3.124/microsoft.visualstudio.telemetry.18.3.124.nupkg"
+    "version": "18.3.193",
+    "hash": "sha256-GgJevUOGi0g7tPhUcYkfbq4vzJ+CkA0aCh1PkVuX+eQ=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.telemetry/18.3.193/microsoft.visualstudio.telemetry.18.3.193.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Threading",
-    "version": "18.7.23",
-    "hash": "sha256-AEtJZag+++zkx/Jt08tNCXyDtug/Mjzd8hIqys1rueU=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading/18.7.23/microsoft.visualstudio.threading.18.7.23.nupkg"
+    "version": "18.7.131",
+    "hash": "sha256-fRteORe/HlJXP058uTMR2I7pQvvIOXSth9msehBe3Bc=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.threading/18.7.131/microsoft.visualstudio.threading.18.7.131.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Analyzers",
-    "version": "18.7.23",
-    "hash": "sha256-KRi8KaS76bUV33CUlutuu+LDlBMH3zFEXIZBYF+OZh8=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading.analyzers/18.7.23/microsoft.visualstudio.threading.analyzers.18.7.23.nupkg"
+    "version": "18.7.131",
+    "hash": "sha256-AA4vZO7DyWqnYpSW8lPznjzu/3NYdfPajeL3cInGD6w=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.threading.analyzers/18.7.131/microsoft.visualstudio.threading.analyzers.18.7.131.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Threading.Only",
@@ -359,6 +353,12 @@
     "hash": "sha256-OhXEAuF9PZAkZuHqHwdVODLjA/rIMqmD7nXJfVAQWA8=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.threading.only/17.13.61/microsoft.visualstudio.threading.only.17.13.61.nupkg"
   },
+  {
+    "pname": "Microsoft.VisualStudio.Threading.Only",
+    "version": "18.7.131",
+    "hash": "sha256-Me/uKbj8qOBVF4YakHj+XRny/8U0MHjWbsiRXBYjMww=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.threading.only/18.7.131/microsoft.visualstudio.threading.only.18.7.131.nupkg"
+  },
   {
     "pname": "Microsoft.VisualStudio.Threading.Only",
     "version": "18.7.23",
@@ -367,9 +367,9 @@
   },
   {
     "pname": "Microsoft.VisualStudio.Utilities.Internal",
-    "version": "16.3.90",
-    "hash": "sha256-3OkOduGmMmenv73Yidzz6dvbRISyjo+hGRYhWOFmV4s=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.visualstudio.utilities.internal/16.3.90/microsoft.visualstudio.utilities.internal.16.3.90.nupkg"
+    "version": "16.3.170",
+    "hash": "sha256-lU5ofA47F9fOppQL5DcrDqaGm2gxBzxWsIWtr8xEpEk=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/microsoft.visualstudio.utilities.internal/16.3.170/microsoft.visualstudio.utilities.internal.16.3.170.nupkg"
   },
   {
     "pname": "Microsoft.VisualStudio.Validation",
@@ -463,9 +463,9 @@
   },
   {
     "pname": "NuGet.Versioning",
-    "version": "8.0.0-rc.47515",
-    "hash": "sha256-0RClYRozgWV4FhRZ670ODHEIsdJWjVMRDA/NgT0v7sg=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.0.0-rc.47515/nuget.versioning.8.0.0-rc.47515.nupkg"
+    "version": "8.0.0-rc.48205",
+    "hash": "sha256-pDIUsNFEhZlcWQnAzVJsiGXohhNUOIcaGhFrHqWDFBw=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.0.0-rc.48205/nuget.versioning.8.0.0-rc.48205.nupkg"
   },
   {
     "pname": "PolyType",
@@ -481,9 +481,9 @@
   },
   {
     "pname": "Roslyn.Diagnostics.Analyzers",
-    "version": "5.12.0-1.26465.4",
-    "hash": "sha256-gaJjQSXadbpRRHvluXoABwDPGjFtd7Bpub8nAiMoZRQ=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.12.0-1.26465.4/roslyn.diagnostics.analyzers.5.12.0-1.26465.4.nupkg"
+    "version": "5.13.0-1.26511.1",
+    "hash": "sha256-L2i72oEAidtUKdBNtduzZ+bYEp9LtbWC+327RBoHsig=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.13.0-1.26511.1/roslyn.diagnostics.analyzers.5.13.0-1.26511.1.nupkg"
   },
   {
     "pname": "SQLitePCLRaw.bundle_green",
@@ -517,9 +517,9 @@
   },
   {
     "pname": "StreamJsonRpc",
-    "version": "2.26.98",
-    "hash": "sha256-fkF+pKDfpzqcZKUL9JcPqlpVjxKrF4QPFP4Ut3+ySns=",
-    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/streamjsonrpc/2.26.98/streamjsonrpc.2.26.98.nupkg"
+    "version": "2.26.114",
+    "hash": "sha256-ahibaPiGsPM0yQyIwjkE+fWQ5VcRMw991Hc5eJniFEg=",
+    "url": "https://pkgs.dev.azure.com/azure-public/3ccf6661-f8ce-4e8a-bb2e-eff943ddd3c7/_packaging/491596af-6d2d-439e-80bb-1ebb3b54f9a8/nuget/v3/flat2/streamjsonrpc/2.26.114/streamjsonrpc.2.26.114.nupkg"
   },
   {
     "pname": "System.Buffers",
@@ -547,9 +547,9 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "3.0.0-rtm.26473.115",
-    "hash": "sha256-y/IBIvMnxz+6wD+mXKLfI0MEa1h018PfpTtbOGNTTSk=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/516521bf-6417-457e-9a9c-0a4bdfde03e7/nuget/v3/flat2/system.commandline/3.0.0-rtm.26473.115/system.commandline.3.0.0-rtm.26473.115.nupkg"
+    "version": "3.0.0-rtm.26480.105",
+    "hash": "sha256-lhk6ZSVP3lSyJ1+ps0OvAkwTcscPZGU4wwQoH1ZJ3dY=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/516521bf-6417-457e-9a9c-0a4bdfde03e7/nuget/v3/flat2/system.commandline/3.0.0-rtm.26480.105/system.commandline.3.0.0-rtm.26480.105.nupkg"
   },
   {
     "pname": "System.ComponentModel.Composition",
@@ -569,66 +569,30 @@
     "hash": "sha256-aGKpD94yaSuK0vmdV8tSPZ4BtHaFZ90H2XxbePvmaMs=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.attributedmodel/10.0.10/system.composition.attributedmodel.10.0.10.nupkg"
   },
-  {
-    "pname": "System.Composition.AttributedModel",
-    "version": "10.0.8",
-    "hash": "sha256-6iUFdykgMj6yOG10qR3TOz6mrQnfDGsr4Q8WP65hBFU=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.attributedmodel/10.0.8/system.composition.attributedmodel.10.0.8.nupkg"
-  },
-  {
-    "pname": "System.Composition.AttributedModel",
-    "version": "10.0.9",
-    "hash": "sha256-+wCJ5EKN5N7doc9gO6hIRvHOkzDyKiRLWXHb6L8m58Y=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.attributedmodel/10.0.9/system.composition.attributedmodel.10.0.9.nupkg"
-  },
   {
     "pname": "System.Composition.Convention",
     "version": "10.0.10",
     "hash": "sha256-o+ptLKlKBZAYri+QVDCeP4ljfXDCQ176fUaI0FeHL2o=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.convention/10.0.10/system.composition.convention.10.0.10.nupkg"
   },
-  {
-    "pname": "System.Composition.Convention",
-    "version": "10.0.8",
-    "hash": "sha256-MIQePJ3OkWpA07U+xH1PwiV88WtSGBaTxUrA1j4hD6Y=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.convention/10.0.8/system.composition.convention.10.0.8.nupkg"
-  },
   {
     "pname": "System.Composition.Hosting",
     "version": "10.0.10",
     "hash": "sha256-VMZs+YqwwIJsCpUiC+kdbDjG7l+qnjk7Nq4Tnbtg058=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.hosting/10.0.10/system.composition.hosting.10.0.10.nupkg"
   },
-  {
-    "pname": "System.Composition.Hosting",
-    "version": "10.0.8",
-    "hash": "sha256-SOAD0Yz8A/XJ8tEi7Q8DL9H7FzTcgg8HAbnZYKiyZNk=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.hosting/10.0.8/system.composition.hosting.10.0.8.nupkg"
-  },
   {
     "pname": "System.Composition.Runtime",
     "version": "10.0.10",
     "hash": "sha256-HTIvnvhcTdMdEv7Y20vK+VuQy9reqOfMQRKWjzeEr+I=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.runtime/10.0.10/system.composition.runtime.10.0.10.nupkg"
   },
-  {
-    "pname": "System.Composition.Runtime",
-    "version": "10.0.8",
-    "hash": "sha256-hRkoJ8S1oD4FKjnaDYwfzX2Pys6QvGiiX6YxrdGgAyA=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.runtime/10.0.8/system.composition.runtime.10.0.8.nupkg"
-  },
   {
     "pname": "System.Composition.TypedParts",
     "version": "10.0.10",
     "hash": "sha256-Qx3V/LSM5jHwnHVl77w3G7jK3EhnFWgmWxCAJ1Fyres=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.typedparts/10.0.10/system.composition.typedparts.10.0.10.nupkg"
   },
-  {
-    "pname": "System.Composition.TypedParts",
-    "version": "10.0.8",
-    "hash": "sha256-NYo2dvMJ9WU0BKIGDkuIpFQHkbZE1sGJAtY8fINFpqo=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.composition.typedparts/10.0.8/system.composition.typedparts.10.0.8.nupkg"
-  },
   {
     "pname": "System.Configuration.ConfigurationManager",
     "version": "10.0.10",
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index 6080097195b3..bf90bb01811d 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -38,18 +38,18 @@ in
 buildDotnetModule (finalAttrs: {
   inherit pname dotnet-sdk dotnet-runtime;
 
-  vsVersion = "11.2.14-prerelease";
+  vsVersion = "11.5.15-prerelease";
   src = fetchFromGitHub {
     owner = "dotnet";
     repo = "roslyn";
     rev = "VSCode-CSharp-${finalAttrs.vsVersion}";
-    hash = "sha256-ROwBKlSO0kkvz79dtBucWrdlp6gCTxtvkreDFbKuQlI=";
+    hash = "sha256-I3wouq/VVUyuq/lsCfQuokTKkD2JsVUVcllQHjbnDvY=";
   };
 
   # versioned independently from vscode-csharp
   # "roslyn" in here:
   # https://github.com/dotnet/vscode-csharp/blob/main/package.json
-  version = "5.12.0-1.26475.2";
+  version = "5.13.0-1.26513.11";
   projectFile = "src/LanguageServer/${project}/${project}.csproj";
   useDotnetFromEnv = true;
   nugetDeps = ./deps.json;
