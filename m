From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasabibackend: 2.3.1 -> 99.99.01
Date: Mon, 06 Oct 2025 03:57:09 +0000
Message-ID: <449015.patch.a4c897c8578c@nixpkgs.nixlore.dev>
In-Reply-To: <449015@nixpkgs.nixlore.dev>
References: <449015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449015/commits/a4c897c8578ce0c29247094e31d5ba1698315428
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasabibackend/deps.json   | 59 +----------------------
 pkgs/by-name/wa/wasabibackend/package.nix |  4 +-
 2 files changed, 4 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/wa/wasabibackend/deps.json b/pkgs/by-name/wa/wasabibackend/deps.json
index 46eb2de206c7..d218bf55aa07 100644
--- a/pkgs/by-name/wa/wasabibackend/deps.json
+++ b/pkgs/by-name/wa/wasabibackend/deps.json
@@ -4,16 +4,6 @@
     "version": "1.2.5",
     "hash": "sha256-0z4RpAt+WvydeCN0GJu4vsMfCxzxmoi+LTE6fQ51NZY="
   },
-  {
-    "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "8.0.0",
-    "hash": "sha256-X8lbEnCVHjMcp28ZPqwFTU3R75mFAHNFW0hE7rATBfw="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "8.0.0",
-    "hash": "sha256-4Ho979nHLi8NRtmeY3/cw0eSUno7gfQhUKwCYejDLIc="
-  },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
     "version": "8.0.0",
@@ -59,11 +49,6 @@
     "version": "4.3.0",
     "hash": "sha256-a3dAiPaVuky0wpcHmpTVtAQJNGZ2v91/oArA+dpJgj8="
   },
-  {
-    "pname": "Microsoft.CSharp",
-    "version": "4.7.0",
-    "hash": "sha256-Enknv2RsFF68lEPdrf5M+BpV1kHoLTVRApKUwuk/pj0="
-  },
   {
     "pname": "Microsoft.Data.Sqlite",
     "version": "8.0.0",
@@ -74,11 +59,6 @@
     "version": "8.0.0",
     "hash": "sha256-aew8/vRyzCc7MMNHziR8tsg66EFkJC+Snst3F+a3Ehc="
   },
-  {
-    "pname": "Microsoft.Extensions.ApiDescription.Server",
-    "version": "6.0.5",
-    "hash": "sha256-RJjBWz+UHxkQE2s7CeGYdTZ218mCufrxl0eBykZdIt4="
-  },
   {
     "pname": "Microsoft.Extensions.Caching.Abstractions",
     "version": "8.0.0",
@@ -234,11 +214,6 @@
     "version": "1.1.0",
     "hash": "sha256-0AqQ2gMS8iNlYkrD+BxtIg7cXMnr9xZHtKAuN4bjfaQ="
   },
-  {
-    "pname": "Microsoft.OpenApi",
-    "version": "1.2.3",
-    "hash": "sha256-OafkxXKnDmLZo5tjifjycax0n0F/OnWQTEZCntBMYR0="
-  },
   {
     "pname": "Microsoft.VisualStudio.Web.CodeGeneration.Contracts",
     "version": "2.0.2",
@@ -266,8 +241,8 @@
   },
   {
     "pname": "NBitcoin",
-    "version": "7.0.27",
-    "hash": "sha256-LrCPSGrMwVOU2BdQxQD/HmhBFlASEtv8o7L8uOQyUWg="
+    "version": "7.0.46",
+    "hash": "sha256-c5KHQ/TYGBTMoKKKo7XYR8r7VTJlaU0ZW6KqWRMjh2Y="
   },
   {
     "pname": "NBitcoin.Secp256k1",
@@ -299,16 +274,6 @@
     "version": "13.0.1",
     "hash": "sha256-K2tSVW4n4beRPzPu3rlVaBEMdGvWSv/3Q1fxaDh4Mjo="
   },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
-  },
-  {
-    "pname": "Newtonsoft.Json.Bson",
-    "version": "1.0.2",
-    "hash": "sha256-ZUj6YFSMZp5CZtXiamw49eZmbp1iYBuNsIKNnjxcRzA="
-  },
   {
     "pname": "NNostr.Client",
     "version": "0.0.49",
@@ -359,26 +324,6 @@
     "version": "2.1.6",
     "hash": "sha256-zHc/YZsd72eXlI8ba1tv58HZWUIiyjJaxq2CCP1hQe8="
   },
-  {
-    "pname": "Swashbuckle.AspNetCore",
-    "version": "6.5.0",
-    "hash": "sha256-thAX5M8OihCU5Pmht5FzQPR7K+gbia580KnI8i9kwUw="
-  },
-  {
-    "pname": "Swashbuckle.AspNetCore.Swagger",
-    "version": "6.5.0",
-    "hash": "sha256-bKJG6fhLBB5rKoVm0nc4PfecBtDg/r2G1hrZ6Izryug="
-  },
-  {
-    "pname": "Swashbuckle.AspNetCore.SwaggerGen",
-    "version": "6.5.0",
-    "hash": "sha256-A+n8r9bM8UU0ZpzS5pHqa/JOX+cY0jTbfTH7XfwbCUM="
-  },
-  {
-    "pname": "Swashbuckle.AspNetCore.SwaggerUI",
-    "version": "6.5.0",
-    "hash": "sha256-BxYBRvabFUIRkZ67YbUY6djxbLPtmPlAfREeFNg8HZ4="
-  },
   {
     "pname": "System.AppContext",
     "version": "4.1.0",
diff --git a/pkgs/by-name/wa/wasabibackend/package.nix b/pkgs/by-name/wa/wasabibackend/package.nix
index cbda1c0f103c..809e800fb6ff 100644
--- a/pkgs/by-name/wa/wasabibackend/package.nix
+++ b/pkgs/by-name/wa/wasabibackend/package.nix
@@ -11,13 +11,13 @@
 }:
 buildDotnetModule rec {
   pname = "wasabibackend";
-  version = "2.3.1";
+  version = "99.99.01";
 
   src = fetchFromGitHub {
     owner = "WalletWasabi";
     repo = "WalletWasabi";
     tag = "v${version}";
-    hash = "sha256-vOvNumR/0agf9Mof0UD3KjJVgN18y6R/OrgLOXwL3K8=";
+    hash = "sha256-MpX9dmhPpm1FIoS7IcCM0d2zS+dcqR4RWAo1L37qpxk=";
   };
 
   projectFile = "WalletWasabi.Backend/WalletWasabi.Backend.csproj";
