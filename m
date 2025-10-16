From: "Airradda" <git@airradda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] grayjay: 8->9
Date: Thu, 16 Oct 2025 19:59:55 +0000
Message-ID: <452706.patch.32d765ebc7ec@nixpkgs.nixlore.dev>
In-Reply-To: <452706@nixpkgs.nixlore.dev>
References: <452706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452706/commits/32d765ebc7eccd163b0cf2ba0359bb25474da981
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21d844a33744c7000d632fc8e5671aa30a26a79c)
---
 pkgs/by-name/gr/grayjay/deps.json   | 5 -----
 pkgs/by-name/gr/grayjay/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index 67803505fa51..fc77a37568c5 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -74,11 +74,6 @@
     "version": "7.4.5",
     "hash": "sha256-IvttjtyJXWVhuJNkqqxNpLwM3WtljHuHSaKtSkblAqE="
   },
-  {
-    "pname": "Microsoft.ClearScript.V8.Native.win-x64",
-    "version": "7.4.3",
-    "hash": "sha256-8lRSVozrki7h64MIgP6v0VWEV1fR1op+hjHd8S4nJ88="
-  },
   {
     "pname": "Microsoft.ClearScript.V8.Native.win-x64",
     "version": "7.4.5",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 14473b9ee80f..559e7879cd01 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -35,13 +35,13 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "8";
+  version = "9";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-inJteBsGrLp09vhhfZnMKmKOot2ElAzDp6TfOlXwsy8=";
+    hash = "sha256-O211trFJ9tQRVdlztp5ER0Ej6SIrCDn45mRGns7NV90=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
