From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grayjay: 10 -> 12
Date: Sat, 18 Oct 2025 05:43:14 +0000
Message-ID: <453129.patch.0d75020c2bd1@nixpkgs.nixlore.dev>
In-Reply-To: <453129@nixpkgs.nixlore.dev>
References: <453129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453129/commits/0d75020c2bd1e5d5ae50c3448793979490fcccf7
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/deps.json   | 10 ++++++++++
 pkgs/by-name/gr/grayjay/package.nix |  6 +++---
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index fc77a37568c5..5777b554270e 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -14,6 +14,11 @@
     "version": "2.1.28",
     "hash": "sha256-qCbqEwIB/j6HToEPpDEdQGGIPGQNmrULrCHnEGZSd5c="
   },
+  {
+    "pname": "FCastSenderSDKDotnet",
+    "version": "0.0.3",
+    "hash": "sha256-5pca9ywSOTVbNsuHKT980hz5sfWe8QQ0HzXwedqfF7M="
+  },
   {
     "pname": "Fizzler",
     "version": "1.2.0",
@@ -59,6 +64,11 @@
     "version": "7.4.5",
     "hash": "sha256-54bbiVJoXDrePISZHuEcOax+kgyaIftL684bt3EgYy8="
   },
+  {
+    "pname": "Microsoft.ClearScript.V8.Native.linux-arm64",
+    "version": "7.4.5",
+    "hash": "sha256-pufUKVsXaKOc7FoKxHwtvMDzx2etOLOzTXvWhBRy1Ho="
+  },
   {
     "pname": "Microsoft.ClearScript.V8.Native.linux-x64",
     "version": "7.4.5",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 3b2269ed1eef..d70b6c7c4b30 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -35,13 +35,13 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "10";
+  version = "12";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-ap0NnjyBjvyFjHPu9vACQMoOXqwz90/8QqSfPFqfh5U=";
+    hash = "sha256-KVmik/YaJAr76QwXYRajXj7EVTJBs2NdbkDvIpLxlFc=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
@@ -52,7 +52,7 @@ let
     sourceRoot = "source/Grayjay.Desktop.Web";
 
     npmBuildScript = "build";
-    npmDepsHash = "sha256-3RMUV6o6422PEuqYg7B+y6JjlaiHDhnwsgsaKEbu5BM=";
+    npmDepsHash = "sha256-3nPzQcDWhPCdLrPvwGY+K0t1OSxWrVwQ3hH7i0eynRU=";
 
     installPhase = ''
       runHook preInstall
