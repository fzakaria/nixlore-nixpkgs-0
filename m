From: "TymanWasTaken" <ty@myriation.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tshock: 6.0.0-pre1 -> 6.1.0
Date: Sat, 21 Mar 2026 22:35:05 +0000
Message-ID: <502049.patch.bb5a3f2d5237@nixpkgs.nixlore.dev>
In-Reply-To: <502049@nixpkgs.nixlore.dev>
References: <502049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502049/commits/bb5a3f2d5237b1d0d2f4914d3896c3d6a7f257fd
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tshock/deps.json   | 56 +++++++++++++++++++++++++-----
 pkgs/by-name/ts/tshock/package.nix |  7 ++--
 2 files changed, 53 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ts/tshock/deps.json b/pkgs/by-name/ts/tshock/deps.json
index 965cf4a0acec..78ccfe809b3f 100644
--- a/pkgs/by-name/ts/tshock/deps.json
+++ b/pkgs/by-name/ts/tshock/deps.json
@@ -66,8 +66,8 @@
   },
   {
     "pname": "ModFramework",
-    "version": "1.1.13",
-    "hash": "sha256-hHIGIONRhs47ER7SW6/LFZYRoBAG1xG/KTkxII4GuQ0="
+    "version": "1.1.15",
+    "hash": "sha256-wxE2PZzSOdsg9hwejRAutjJV3Q0srJl0xrk232GVpjg="
   },
   {
     "pname": "Mono.Cecil",
@@ -91,8 +91,8 @@
   },
   {
     "pname": "MonoMod.Core",
-    "version": "1.2.2",
-    "hash": "sha256-yumeVML9tOjGp1KHKETGBoylTBwIr8ZUjxZ0SCRrB+c="
+    "version": "1.2.3",
+    "hash": "sha256-+lW1q6iVXb4jXvPoRp7KGJdZ6KlZUGtHBFnFo5dA7lg="
   },
   {
     "pname": "MonoMod.ILHelpers",
@@ -101,8 +101,8 @@
   },
   {
     "pname": "MonoMod.RuntimeDetour",
-    "version": "25.2.2",
-    "hash": "sha256-pjqeamXxZ2E9vxS7jn2o5UfPutdxoEN0Ps/9XtxdEqs="
+    "version": "25.2.3",
+    "hash": "sha256-SNecVmNFMCH3SeUajvSvULSwaxcruYspZzlOxO7cdAE="
   },
   {
     "pname": "MonoMod.Utils",
@@ -134,26 +134,51 @@
     "version": "6.12.1",
     "hash": "sha256-k6JAFqHFinTakwNuW666aXYPhR7TpI/rb+KbHm1S2TM="
   },
+  {
+    "pname": "NuGet.Common",
+    "version": "6.13.2",
+    "hash": "sha256-ASLa/Jigg5Eop0ZrXPl98RW2rxnJRC7pbbxhuV74hFw="
+  },
   {
     "pname": "NuGet.Configuration",
     "version": "6.12.1",
     "hash": "sha256-e/4lvyl7o7g4aWTAtr9S2yiGgk7V0E9p6DXpsy7GgVw="
   },
+  {
+    "pname": "NuGet.Configuration",
+    "version": "6.13.2",
+    "hash": "sha256-z8VW1YdRDanyyRTDYRvRkSv/XPR3c/hMM1y8cNNjx0Y="
+  },
   {
     "pname": "NuGet.Frameworks",
     "version": "6.12.1",
     "hash": "sha256-GGpkbas+PNLx35vvr3nyAVz5lY/aeoMx6qjmT368Lpg="
   },
+  {
+    "pname": "NuGet.Frameworks",
+    "version": "6.13.2",
+    "hash": "sha256-caDyc+WgYOo43AUTjtbP0MyvYDb6JweEKDdIul61Cac="
+  },
   {
     "pname": "NuGet.Packaging",
     "version": "6.12.1",
     "hash": "sha256-3h8Nmjpt383+dCg9GJ1BJ26UirwEQsWCPcTiT0+wGeI="
   },
+  {
+    "pname": "NuGet.Packaging",
+    "version": "6.13.2",
+    "hash": "sha256-lhO+SFwIYZ4aPHxIGm5ubkkE2a5Ve2xgtroRbNh7hpw="
+  },
   {
     "pname": "NuGet.Protocol",
     "version": "6.12.1",
     "hash": "sha256-l+CHnAcit6Y9OjBxereRP5JzOuWbuZZQYkFOKsUkdQ8="
   },
+  {
+    "pname": "NuGet.Protocol",
+    "version": "6.13.2",
+    "hash": "sha256-5lnAHHZjy7A4vgv65AeBAs64mSNpuoUjxW3HnrMpuzY="
+  },
   {
     "pname": "NuGet.Resolver",
     "version": "6.12.1",
@@ -164,10 +189,15 @@
     "version": "6.12.1",
     "hash": "sha256-f/ejCuzCAwKs4N4Ec6yf2RovrhBT0nj0hRDP+03/Iy4="
   },
+  {
+    "pname": "NuGet.Versioning",
+    "version": "6.13.2",
+    "hash": "sha256-gmpyBpKnt+GHqgx/2uFKp+J2csbxEAy1E7WdVT117sw="
+  },
   {
     "pname": "OTAPI.Upcoming",
-    "version": "3.2.4",
-    "hash": "sha256-XOE1fX9FDwCXUVh/TuMvmOxHxtZj+2+upHwQ2NoXzy4="
+    "version": "3.3.11",
+    "hash": "sha256-2v5hl1UUSUmGWnZXWKx2Y3ZmLUwbI0PlEb6mlb9qO0U="
   },
   {
     "pname": "runtime.any.System.Collections",
@@ -344,6 +374,11 @@
     "version": "4.3.0",
     "hash": "sha256-afY7VUtD6w/5mYqrce8kQrvDIfS2GXDINDh73IjxJKc="
   },
+  {
+    "pname": "System.Collections.Immutable",
+    "version": "8.0.0",
+    "hash": "sha256-F7OVjKNwpqbUh8lTidbqJWYi476nsq9n+6k0+QVRo3w="
+  },
   {
     "pname": "System.Collections.NonGeneric",
     "version": "4.3.0",
@@ -439,6 +474,11 @@
     "version": "4.3.0",
     "hash": "sha256-LMnfg8Vwavs9cMnq9nNH8IWtAtSfk0/Fy4s4Rt9r1kg="
   },
+  {
+    "pname": "System.IO.Packaging",
+    "version": "9.0.2",
+    "hash": "sha256-633GG/fTf5MHhi5RrCiuD5q2JzWUUeuDashmYWIBrXo="
+  },
   {
     "pname": "System.IO.Pipelines",
     "version": "6.0.3",
diff --git a/pkgs/by-name/ts/tshock/package.nix b/pkgs/by-name/ts/tshock/package.nix
index fd1aa6bc96fc..8a3829ea13ed 100644
--- a/pkgs/by-name/ts/tshock/package.nix
+++ b/pkgs/by-name/ts/tshock/package.nix
@@ -4,16 +4,17 @@
   buildDotnetModule,
   dotnet-sdk_9,
   dotnet-runtime_9,
+  nix-update-script,
 }:
 buildDotnetModule rec {
   pname = "tshock";
-  version = "6.0.0-pre1";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "Pryaxis";
     repo = "TShock";
     rev = "v${version}";
-    hash = "sha256-nMCtOSfhneE4q/bqZcLVkfxObOpCEgNpSODMErKuTYw=";
+    hash = "sha256-s6v/OUZmU0/kOH83N7xnurXdAtf49q/X69XWcKrKi/c=";
     fetchSubmodules = true;
   };
 
@@ -34,6 +35,8 @@ buildDotnetModule rec {
   nugetSource = "https://api.nuget.org/v3/index.json";
   nugetDeps = ./deps.json;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/Pryaxis/TShock";
     description = "Modded server software for Terraria, providing a plugin system and inbuilt tools such as anti-cheat, server-side characters, groups, permissions, and item bans";
