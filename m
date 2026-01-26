From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grayjay: 13 -> 16
Date: Mon, 26 Jan 2026 23:01:14 +0000
Message-ID: <484205.patch.7f957b78247f@nixpkgs.nixlore.dev>
In-Reply-To: <484205@nixpkgs.nixlore.dev>
References: <484205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484205/commits/7f957b78247f700340b6adbcf733b2e2dcfdf2a0
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/deps.json   | 39 ++---------------------------
 pkgs/by-name/gr/grayjay/package.nix |  9 +++----
 2 files changed, 6 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index 51247df06851..c761e2390413 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -4,11 +4,6 @@
     "version": "3.1.2",
     "hash": "sha256-v7ZoEFZyhF8VcRZj1uim4HNiRsG+XdJ4x/dwPBIWUz8="
   },
-  {
-    "pname": "coverlet.collector",
-    "version": "6.0.0",
-    "hash": "sha256-IEmweTMapcPhFHpmJsPXfmMhravYOrWupgjeOvMmQ4o="
-  },
   {
     "pname": "Dapper",
     "version": "2.1.28",
@@ -16,8 +11,8 @@
   },
   {
     "pname": "FCastSenderSDKDotnet",
-    "version": "0.0.5",
-    "hash": "sha256-UTCgJ1M0n7PcVoU/7slh5sFitJ+t7ZdgkdUDZ5CVvGk="
+    "version": "0.0.7",
+    "hash": "sha256-/eHsYJd+7cqDVMW+XiKBPBrjR+eVLUpYazb96Bh3fac="
   },
   {
     "pname": "Fizzler",
@@ -94,11 +89,6 @@
     "version": "17.3.2",
     "hash": "sha256-APxmbKMNQKWuFQMJjkVr2zIqv/bLUTMm5NRGVLegBbg="
   },
-  {
-    "pname": "Microsoft.CodeCoverage",
-    "version": "17.6.0",
-    "hash": "sha256-sYk+9Gj1M1HI6yEB8ZJQ4fiqGjYos+orebV8blFDSQs="
-  },
   {
     "pname": "Microsoft.CSharp",
     "version": "4.0.1",
@@ -124,11 +114,6 @@
     "version": "17.3.2",
     "hash": "sha256-1fZ/rrSbuyYUfvwyA3otFQdL0Y/H48goAVyhiLs1oF4="
   },
-  {
-    "pname": "Microsoft.NET.Test.Sdk",
-    "version": "17.6.0",
-    "hash": "sha256-pogseJyMGIikTZORsDXKwyAhRPTkxiOAAV+ceR6/3K4="
-  },
   {
     "pname": "Microsoft.NETCore.Platforms",
     "version": "1.1.0",
@@ -144,21 +129,11 @@
     "version": "17.3.2",
     "hash": "sha256-wdLQSEjvFjApEKU82Ev+y1kHVxeIlrjkuj3wNktGQy8="
   },
-  {
-    "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "17.6.0",
-    "hash": "sha256-weQPisiWSuM5VEeZco4S0QHEXd2bZZwlbyHoaCET4uc="
-  },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
     "version": "17.3.2",
     "hash": "sha256-ySBqawHGZ/Dwoj2UnAzk1Ezxt4qR1AuEY73U/buqNiE="
   },
-  {
-    "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "17.6.0",
-    "hash": "sha256-Ee2SKz5/571l1aYP0b/Gfamsz+v6cjzyu2sKTC6Ld5s="
-  },
   {
     "pname": "Microsoft.Win32.Primitives",
     "version": "4.3.0",
@@ -169,21 +144,11 @@
     "version": "2.2.10",
     "hash": "sha256-xpt9NDMDkoV/SzTWLgpKbqMOnhbUKZlBrdFwMGwpzHA="
   },
-  {
-    "pname": "MSTest.TestAdapter",
-    "version": "3.0.4",
-    "hash": "sha256-cxynZ6I681YIclJeGtv1OiAxMOdx7FDyVIzNOg10Tgo="
-  },
   {
     "pname": "MSTest.TestFramework",
     "version": "2.2.10",
     "hash": "sha256-PEoY4N5F+xhQa6wXiX8SaVHAxw9C7fN+zSNfoModt0g="
   },
-  {
-    "pname": "MSTest.TestFramework",
-    "version": "3.0.4",
-    "hash": "sha256-aJqGvGfM2fl2dG05PFgPth/1qMhVpDRBMWuNu4yt4Dc="
-  },
   {
     "pname": "NETStandard.Library",
     "version": "1.6.1",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 090a20d27575..3f0e5fc02c2b 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -41,13 +41,13 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "13";
+  version = "16";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-cnOhyaeoDXPaeRJnJpx1HcegWitcfMJe/vezxZ/zpFQ=";
+    hash = "sha256-g7q59lh4h9G3WX1v29lTyavCaZpWpgmqAf1nl91qk3Q=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
@@ -58,7 +58,7 @@ let
     sourceRoot = "source/Grayjay.Desktop.Web";
 
     npmBuildScript = "build";
-    npmDepsHash = "sha256-3nPzQcDWhPCdLrPvwGY+K0t1OSxWrVwQ3hH7i0eynRU=";
+    npmDepsHash = "sha256-3yJIPkuEvkFL9Wb4y/r0yEULQbXx/wHqicFBLzOPj68=";
 
     installPhase = ''
       runHook preInstall
@@ -114,7 +114,6 @@ buildDotnetModule (finalAttrs: {
   ];
 
   testProjectFile = [
-    "Grayjay.Desktop.Tests/Grayjay.Desktop.Tests.csproj"
     "Grayjay.Engine/Grayjay.Engine.Tests/Grayjay.Engine.Tests.csproj"
   ];
 
@@ -203,7 +202,7 @@ buildDotnetModule (finalAttrs: {
       integrations.
     '';
     homepage = "https://grayjay.app/desktop/";
-    license = lib.licenses.sfl;
+    # license = lib.licenses.sfl;
     maintainers = with lib.maintainers; [
       kruziikrel13
       samfundev
