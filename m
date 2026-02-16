From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedx-cli: 0.27.2 -> 0.30.0
Date: Mon, 16 Feb 2026 13:48:41 +0000
Message-ID: <491040.patch.62cb7c977e51@nixpkgs.nixlore.dev>
In-Reply-To: <491040@nixpkgs.nixlore.dev>
References: <491040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491040/commits/62cb7c977e51a6257f91c3e92298136df8af9d0f
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/by-name/cy/cyclonedx-cli/deps.json   | 49 ++++++++---------------
 pkgs/by-name/cy/cyclonedx-cli/package.nix |  9 +----
 2 files changed, 19 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedx-cli/deps.json b/pkgs/by-name/cy/cyclonedx-cli/deps.json
index 63ede3c42f13..d83d3a609d9b 100644
--- a/pkgs/by-name/cy/cyclonedx-cli/deps.json
+++ b/pkgs/by-name/cy/cyclonedx-cli/deps.json
@@ -16,23 +16,23 @@
   },
   {
     "pname": "CycloneDX.Core",
-    "version": "8.0.3",
-    "hash": "sha256-d9GiOXYxQ1Sv35rN5jywhgTS+HKHSydHVcJNbKs7Htg="
+    "version": "11.0.0",
+    "hash": "sha256-i1H/+oH4yljhvXg0PnM87F9qu2RtvPco7adZ2uxzOpY="
   },
   {
     "pname": "CycloneDX.Spdx",
-    "version": "8.0.3",
-    "hash": "sha256-86E8rIXeE6gu+W3yK33abZ5w5zwuDR0Qv5texxJnsv0="
+    "version": "11.0.0",
+    "hash": "sha256-JOY+PjDApeXdJlCXhcr91lUiC6DOQEcjoYuQbBaaiog="
   },
   {
     "pname": "CycloneDX.Spdx.Interop",
-    "version": "8.0.3",
-    "hash": "sha256-WpM0VZAjhN2f/IckRIzIeMIkpir9ZNAW+0ZGxL2cBNY="
+    "version": "11.0.0",
+    "hash": "sha256-N682Lern6x18EJlRuJDR+T7/n5+2DWXp4Kz1MNuGqEM="
   },
   {
     "pname": "CycloneDX.Utils",
-    "version": "8.0.3",
-    "hash": "sha256-CW6e3uPmCP1U98fcQsiDvn3fLkQOGcchPiUNq4aXDbQ="
+    "version": "11.0.0",
+    "hash": "sha256-3rBD3lAzQiv0TghEbfxCVUQoWNOX8tzFew7V0s4NRpE="
   },
   {
     "pname": "JetBrains.Annotations",
@@ -64,11 +64,6 @@
     "version": "4.0.1",
     "hash": "sha256-0huoqR2CJ3Z9Q2peaKD09TV3E6saYSqDGZ290K8CrH8="
   },
-  {
-    "pname": "Microsoft.CSharp",
-    "version": "4.4.1",
-    "hash": "sha256-7/gsQHWAuFWrcVpVharASTNL+Mvl6Gw+AAw41k0MzXw="
-  },
   {
     "pname": "Microsoft.NET.Test.Sdk",
     "version": "17.3.2",
@@ -391,8 +386,13 @@
   },
   {
     "pname": "System.CommandLine",
-    "version": "2.0.0-beta1.21308.1",
-    "hash": "sha256-14pgyMy3F86XickXZB+AMX6uMTkVvBg5tV90p1G+4yY="
+    "version": "2.0.0-beta4.22272.1",
+    "hash": "sha256-zSO+CYnMH8deBHDI9DHhCPj79Ce3GOzHCyH1/TiHxcc="
+  },
+  {
+    "pname": "System.CommandLine.NamingConventionBinder",
+    "version": "2.0.0-beta4.22272.1",
+    "hash": "sha256-Ffzs51XiFraSX1efQRO1IyiNraIgi8aOdkRRzCT6DB4="
   },
   {
     "pname": "System.Console",
@@ -529,11 +529,6 @@
     "version": "4.3.0",
     "hash": "sha256-+3pvhZY7rip8HCbfdULzjlC9FPZFpYoQxhkcuFm2wk8="
   },
-  {
-    "pname": "System.Memory",
-    "version": "4.5.4",
-    "hash": "sha256-3sCEfzO4gj5CYGctl9ZXQRRhwAraMQfse7yzKoRe65E="
-  },
   {
     "pname": "System.Net.Http",
     "version": "4.3.0",
@@ -664,11 +659,6 @@
     "version": "4.3.0",
     "hash": "sha256-51813WXpBIsuA6fUtE5XaRQjcWdQ2/lmEokJt97u0Rg="
   },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.0.0",
-    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
-  },
   {
     "pname": "System.Runtime.Extensions",
     "version": "4.1.0",
@@ -809,15 +799,10 @@
     "version": "4.3.0",
     "hash": "sha256-vufHXg8QAKxHlujPHHcrtGwAqFmsCD6HKjfDAiHyAYc="
   },
-  {
-    "pname": "System.Text.Encodings.Web",
-    "version": "6.0.0",
-    "hash": "sha256-UemDHGFoQIG7ObQwRluhVf6AgtQikfHEoPLC6gbFyRo="
-  },
   {
     "pname": "System.Text.Json",
-    "version": "6.0.2",
-    "hash": "sha256-YLpB48NRiQ8oCuUx0AHJzqUHYgUwXW/60shFkkN/5tM="
+    "version": "8.0.5",
+    "hash": "sha256-yKxo54w5odWT6nPruUVsaX53oPRe+gKzGvLnnxtwP68="
   },
   {
     "pname": "System.Text.RegularExpressions",
diff --git a/pkgs/by-name/cy/cyclonedx-cli/package.nix b/pkgs/by-name/cy/cyclonedx-cli/package.nix
index 448f1c7c5506..7769ef30c367 100644
--- a/pkgs/by-name/cy/cyclonedx-cli/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-cli/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "cyclonedx-cli";
-  version = "0.27.2";
+  version = "0.30.0";
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cyclonedx-cli";
     tag = "v${version}";
-    hash = "sha256-QU/MaT8iIf/9VpOb2mixOfOtG/J+sE7S0mT6BKYQnlI=";
+    hash = "sha256-a9jUJqj/h2u2SrIQkQV8aFSzys+RVEI2yNlHTJpll+M=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
@@ -24,11 +24,6 @@ buildDotnetModule rec {
     find . ! -name 'cyclonedx' -type f -exec rm -f {} +
   '';
 
-  postPatch = ''
-    substituteInPlace src/cyclonedx/cyclonedx.csproj tests/cyclonedx.tests/cyclonedx.tests.csproj \
-      --replace-fail 'net6.0' 'net8.0'
-  '';
-
   meta = {
     description = "CycloneDX CLI tool for SBOM analysis, merging, diffs and format conversions";
     homepage = "https://github.com/CycloneDX/cyclonedx-cli";
