From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-artifacts-credprovider: 2.0.1 -> 2.0.6
Date: Sun, 10 May 2026 19:08:51 +0000
Message-ID: <518807.patch.c04298a1a2e6@nixpkgs.nixlore.dev>
In-Reply-To: <518807@nixpkgs.nixlore.dev>
References: <518807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518807/commits/c04298a1a2e6b2f2888acd3c7112992e426cca05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../az/azure-artifacts-credprovider/deps.json | 60 ++++++++++++++-----
 .../azure-artifacts-credprovider/package.nix  |  4 +-
 2 files changed, 47 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/az/azure-artifacts-credprovider/deps.json b/pkgs/by-name/az/azure-artifacts-credprovider/deps.json
index ed692b421fda..de24b9794cdf 100644
--- a/pkgs/by-name/az/azure-artifacts-credprovider/deps.json
+++ b/pkgs/by-name/az/azure-artifacts-credprovider/deps.json
@@ -17,6 +17,12 @@
     "hash": "sha256-mUQ63atpT00r49ca50uZu2YCiLg3yd6r3HzTryqcuEA=",
     "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.applicationinsights/2.22.0/microsoft.applicationinsights.2.22.0.nupkg"
   },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "6.0.0",
+    "hash": "sha256-49+H/iFwp+AfCICvWcqo9us4CzxApPKC37Q5Eqrw+JU=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.bcl.asyncinterfaces/6.0.0/microsoft.bcl.asyncinterfaces.6.0.0.nupkg"
+  },
   {
     "pname": "Microsoft.Build.Tasks.Git",
     "version": "1.0.0-beta2-19554-01",
@@ -79,27 +85,27 @@
   },
   {
     "pname": "Microsoft.Identity.Client",
-    "version": "4.77.1",
-    "hash": "sha256-Kj+pzEEhnr+ulzETuvOKmxmRfdYv5ZfToHc3AvyQEr0=",
-    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client/4.77.1/microsoft.identity.client.4.77.1.nupkg"
+    "version": "4.85.1",
+    "hash": "sha256-ltjJjzQBEmff+ghE+sg9kuI5zwMLdC0yx+2syV6dQdM=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client/4.85.1/microsoft.identity.client.4.85.1.nupkg"
   },
   {
     "pname": "Microsoft.Identity.Client.Broker",
-    "version": "4.77.1",
-    "hash": "sha256-ZttD8DujZB3HUx+oeADnkiMDLe8Wb2eFw03vlAtOLz4=",
-    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client.broker/4.77.1/microsoft.identity.client.broker.4.77.1.nupkg"
+    "version": "4.85.1",
+    "hash": "sha256-rt1xLAAwXg2afAFpYLqQ4GoLiVVqwVco5bJW6nL/r40=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client.broker/4.85.1/microsoft.identity.client.broker.4.85.1.nupkg"
   },
   {
     "pname": "Microsoft.Identity.Client.Extensions.Msal",
-    "version": "4.77.1",
-    "hash": "sha256-s1JeDN3H3auUz2Js+ladXfwz0Z0AKIWxLPTb5+zE1TM=",
-    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client.extensions.msal/4.77.1/microsoft.identity.client.extensions.msal.4.77.1.nupkg"
+    "version": "4.85.1",
+    "hash": "sha256-JKYdsvy8xd89WbO8KfPUejiIJrRjUBEn9KOAWbILz7c=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client.extensions.msal/4.85.1/microsoft.identity.client.extensions.msal.4.85.1.nupkg"
   },
   {
     "pname": "Microsoft.Identity.Client.NativeInterop",
-    "version": "0.19.4",
-    "hash": "sha256-f4FmUEUZ5O20itkik7noUzQdawKKVlmVsgebFE4PvWA=",
-    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client.nativeinterop/0.19.4/microsoft.identity.client.nativeinterop.0.19.4.nupkg"
+    "version": "0.20.6",
+    "hash": "sha256-PbaN21Juuh5fnfp84uX+QtGXJ0NmFGEQE/WjylnWD8M=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/microsoft.identity.client.nativeinterop/0.20.6/microsoft.identity.client.nativeinterop.0.20.6.nupkg"
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
@@ -349,9 +355,9 @@
   },
   {
     "pname": "System.Formats.Asn1",
-    "version": "6.0.1",
-    "hash": "sha256-gfGxcaWpVO92BJrl24pXi09KSgW2rSy3HGv0+V8hGgo=",
-    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.formats.asn1/6.0.1/system.formats.asn1.6.0.1.nupkg"
+    "version": "8.0.1",
+    "hash": "sha256-may/Wg+esmm1N14kQTG4ESMBi+GQKPp0ZrrBo/o6OXM=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.formats.asn1/8.0.1/system.formats.asn1.8.0.1.nupkg"
   },
   {
     "pname": "System.IO.FileSystem.AccessControl",
@@ -371,12 +377,24 @@
     "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E=",
     "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.memory/4.5.4/system.memory.4.5.4.nupkg"
   },
+  {
+    "pname": "System.Memory",
+    "version": "4.5.5",
+    "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.memory/4.5.5/system.memory.4.5.5.nupkg"
+  },
   {
     "pname": "System.Numerics.Vectors",
     "version": "4.4.0",
     "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U=",
     "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.numerics.vectors/4.4.0/system.numerics.vectors.4.4.0.nupkg"
   },
+  {
+    "pname": "System.Numerics.Vectors",
+    "version": "4.5.0",
+    "hash": "sha256-qdSTIFgf2htPS+YhLGjAGiLN8igCYJnCCo6r78+Q+c8=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.numerics.vectors/4.5.0/system.numerics.vectors.4.5.0.nupkg"
+  },
   {
     "pname": "System.Reflection.Metadata",
     "version": "1.6.0",
@@ -419,6 +437,12 @@
     "hash": "sha256-qOyWEBbNr3EjyS+etFG8/zMbuPjA+O+di717JP9Cxyg=",
     "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.security.accesscontrol/6.0.0/system.security.accesscontrol.6.0.0.nupkg"
   },
+  {
+    "pname": "System.Security.Cryptography.Cng",
+    "version": "5.0.0",
+    "hash": "sha256-nOJP3vdmQaYA07TI373OvZX6uWshETipvi5KpL7oExo=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.security.cryptography.cng/5.0.0/system.security.cryptography.cng.5.0.0.nupkg"
+  },
   {
     "pname": "System.Security.Cryptography.Pkcs",
     "version": "6.0.4",
@@ -467,6 +491,12 @@
     "hash": "sha256-UijYh0dxFjFinMPSTJob96oaRkNm+Wsa+7Ffg6mRnsc=",
     "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.text.json/6.0.10/system.text.json.6.0.10.nupkg"
   },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.5.4",
+    "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng=",
+    "url": "https://pkgs.dev.azure.com/artifacts-public/02d91361-94bc-4deb-ad0d-192aeb45aba2/_packaging/ed062375-12d3-41ae-84aa-f3a5cee3a2a8/nuget/v3/flat2/system.threading.tasks.extensions/4.5.4/system.threading.tasks.extensions.4.5.4.nupkg"
+  },
   {
     "pname": "System.Windows.Extensions",
     "version": "6.0.0",
diff --git a/pkgs/by-name/az/azure-artifacts-credprovider/package.nix b/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
index 474a85255452..9e760a1a5d7a 100644
--- a/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
+++ b/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
@@ -8,12 +8,12 @@
 buildDotnetModule rec {
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
-  version = "2.0.1";
+  version = "2.0.6";
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "artifacts-credprovider";
     rev = "v${version}";
-    sha256 = "sha256-rllLLSSebnnmsBtj+oj5FK6qyh4qPf0Zn7fKCnhrHpQ=";
+    sha256 = "sha256-Fqz68bZvh1KgckOINmPewjRu/JeRp/cHvHUjKD8ZkxM=";
   };
   pname = "azure-artifacts-credprovider";
   projectFile = "CredentialProvider.Microsoft/CredentialProvider.Microsoft.csproj";
