From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: 0.26.1 -> 0.26.2
Date: Fri, 30 Oct 2026 20:37:43 +0000
Message-ID: <581126.patch.afbb6e95509b@nixpkgs.nixlore.dev>
In-Reply-To: <581126@nixpkgs.nixlore.dev>
References: <581126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581126/commits/afbb6e95509b0bd4993fe29b9dea468c8178c073
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slskd/deps.json   | 100 ------------------------------
 pkgs/by-name/sl/slskd/package.nix |   6 +-
 2 files changed, 3 insertions(+), 103 deletions(-)

diff --git a/pkgs/by-name/sl/slskd/deps.json b/pkgs/by-name/sl/slskd/deps.json
index 3ee084afab3f..d275db9f7427 100644
--- a/pkgs/by-name/sl/slskd/deps.json
+++ b/pkgs/by-name/sl/slskd/deps.json
@@ -29,26 +29,11 @@
     "version": "4.18.1",
     "hash": "sha256-5hZm1Rx4n0e2JNsJ6lketE3c8z6AFdquTgKCQORqRfc="
   },
-  {
-    "pname": "BenchmarkDotNet",
-    "version": "0.15.4",
-    "hash": "sha256-06/H+bX0tnLq3BIDV08klymQEF4YOI3fnbH9hVGBCPA="
-  },
-  {
-    "pname": "BenchmarkDotNet.Annotations",
-    "version": "0.15.4",
-    "hash": "sha256-kDbSs/rzshijG/71GGAPh3lre9sk1oomczTeVs4eygg="
-  },
   {
     "pname": "Castle.Core",
     "version": "4.4.0",
     "hash": "sha256-7hLBAHnB+drr2yU4w3o05eMX2ADy/rXN3XRPBn1d7GY="
   },
-  {
-    "pname": "CommandLineParser",
-    "version": "2.9.1",
-    "hash": "sha256-ApU9y1yX60daSjPk3KYDBeJ7XZByKW8hse9NRZGcjeo="
-  },
   {
     "pname": "coverlet.msbuild",
     "version": "10.0.1",
@@ -74,16 +59,6 @@
     "version": "10.1.301",
     "hash": "sha256-mJZgPWzVXH/bqEH4DKWOQzzJdTvV8xTtJdj4s4nRzYk="
   },
-  {
-    "pname": "Gee.External.Capstone",
-    "version": "2.3.0",
-    "hash": "sha256-wdYT/F8SLL72OIVv/Q/hfLMfhlWMnhDNCTWx+wWlPoU="
-  },
-  {
-    "pname": "Iced",
-    "version": "1.21.0",
-    "hash": "sha256-0xYTYX4935Ejm7yUqMWHhJtCNuj4oqK6Weojl6FIfHo="
-  },
   {
     "pname": "IPAddressRange",
     "version": "6.3.0",
@@ -129,26 +104,6 @@
     "version": "10.0.9",
     "hash": "sha256-lMpbw7f4Im8BxD57s3s+mii5svedLbEifXGkUXrNe74="
   },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "1.1.0",
-    "hash": "sha256-QYVojfqSZKbF8P6D/aacfxfumMaRUD9SEEQbzw73Bbc="
-  },
-  {
-    "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "3.11.0",
-    "hash": "sha256-hQ2l6E6PO4m7i+ZsfFlEx+93UsLPo4IY3wDkNG11/Sw="
-  },
-  {
-    "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "4.14.0",
-    "hash": "sha256-ne/zxH3GqoGB4OemnE8oJElG5mai+/67ASaKqwmL2BE="
-  },
-  {
-    "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "4.14.0",
-    "hash": "sha256-5Mzj3XkYYLkwDWh17r1NEXSbXwwWYQPiOmkSMlgo1JY="
-  },
   {
     "pname": "Microsoft.CodeAnalysis.NetAnalyzers",
     "version": "10.0.301",
@@ -169,31 +124,6 @@
     "version": "10.0.9",
     "hash": "sha256-qecYi4Zv3k1rMG66B5NUGv0GfUZwJ/CuFOZx/McApYk="
   },
-  {
-    "pname": "Microsoft.Diagnostics.NETCore.Client",
-    "version": "0.2.410101",
-    "hash": "sha256-+GC6mbob+nA9m40niHEJ/GanLYhvAx4RVjWaexcjmCA="
-  },
-  {
-    "pname": "Microsoft.Diagnostics.NETCore.Client",
-    "version": "0.2.510501",
-    "hash": "sha256-vaYSgSoyPH0XJ+CVZq+XlSyL1tJgZ5kEXKMwYx+1I9w="
-  },
-  {
-    "pname": "Microsoft.Diagnostics.Runtime",
-    "version": "3.1.512801",
-    "hash": "sha256-nDE0cI9oVGPE4aKsmq81ojRizZC/Oi+5W4N97bg3c4A="
-  },
-  {
-    "pname": "Microsoft.Diagnostics.Tracing.TraceEvent",
-    "version": "3.1.21",
-    "hash": "sha256-Zk2nRqnBMWdn5FHexMOGxFiqX95sJkYdLVd3T8TMPT8="
-  },
-  {
-    "pname": "Microsoft.DotNet.PlatformAbstractions",
-    "version": "3.1.6",
-    "hash": "sha256-RfM2qXiqdiamPkXr4IDkNc0IZSF9iTZv4uou/E7zNS0="
-  },
   {
     "pname": "Microsoft.EntityFrameworkCore",
     "version": "10.0.9",
@@ -389,21 +319,11 @@
     "version": "10.0.9",
     "hash": "sha256-644xYxPB+PtwGUTAKJV9wByXHWFkR5Ol0p08wFQwMm4="
   },
-  {
-    "pname": "Microsoft.Extensions.Logging",
-    "version": "2.1.1",
-    "hash": "sha256-HnEBmAhweBalCAeX+KZ4kEL3GXEVDBg6Uq4H4LJ56oo="
-  },
   {
     "pname": "Microsoft.Extensions.Logging",
     "version": "3.1.0",
     "hash": "sha256-BDrsqgiLYAphIOlnEuXy6iLoED/ykFO53merHCSGfrQ="
   },
-  {
-    "pname": "Microsoft.Extensions.Logging",
-    "version": "6.0.0",
-    "hash": "sha256-8WsZKRGfXW5MsXkMmNVf6slrkw+cR005czkOP2KUqTk="
-  },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
     "version": "10.0.0",
@@ -554,11 +474,6 @@
     "version": "3.0.271",
     "hash": "sha256-tFWy8Jg/XVJfVOddjXeCAizq/AUljJrq6J8PF6ArYSU="
   },
-  {
-    "pname": "Perfolizer",
-    "version": "0.5.3",
-    "hash": "sha256-rDhNfnyxl5fpMAQOM4dCxBBlbeh0gjSSk2sfXjHCksQ="
-  },
   {
     "pname": "prometheus-net",
     "version": "3.1.2",
@@ -729,11 +644,6 @@
     "version": "10.2.3",
     "hash": "sha256-7LJcUhAdEGhZ6CXIfjA1kDj+pZs3U6dgDTvX5KoXdIY="
   },
-  {
-    "pname": "System.CodeDom",
-    "version": "9.0.5",
-    "hash": "sha256-XIZLBpvIDxx6h6tfvG5wz2BJ6O4f1IwCXn1mC4RLXlY="
-  },
   {
     "pname": "System.Configuration.ConfigurationManager",
     "version": "8.0.0",
@@ -754,16 +664,6 @@
     "version": "8.0.1",
     "hash": "sha256-hW4f9zWs0afxPbcMqCA/FAGvBZbBFSkugIOurswomHg="
   },
-  {
-    "pname": "System.Management",
-    "version": "9.0.5",
-    "hash": "sha256-r1BSfaOI0SSl3ScAUXIYDiEjnljqEJ5Ncx3fXjtwTaU="
-  },
-  {
-    "pname": "System.Reflection.TypeExtensions",
-    "version": "4.7.0",
-    "hash": "sha256-GEtCGXwtOnkYejSV+Tfl+DqyGq5jTUaVyL9eMupMHBM="
-  },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
     "version": "8.0.0",
diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index 96573bc4bfef..837298feab27 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -18,13 +18,13 @@ let
 in
 buildDotnetModule rec {
   pname = "slskd";
-  version = "0.26.1";
+  version = "0.26.2";
 
   src = fetchFromGitHub {
     owner = "slskd";
     repo = "slskd";
     tag = version;
-    hash = "sha256-dS7XowyprQx76Iw7we5j2Rpansk1BmFc5kYN0oYU9sU=";
+    hash = "sha256-NYJg56/wD1gVm1Pid9H84youkYXmN8WUHrMZa9DrG9s=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +37,7 @@ buildDotnetModule rec {
     name = "${pname}-${version}-npm-deps";
     inherit src;
     sourceRoot = "${src.name}/${npmRoot}";
-    hash = "sha256-LtzJQ2x3VBdiAwYl8canAhRNmNk9SPP9LKFkYSDy9bM=";
+    hash = "sha256-nfCT3yBvmRYneuOFD6wx0vUWyTxK0GQ6uOUIfzRT7tE=";
   };
 
   projectFile = "src/slskd/slskd.csproj";
