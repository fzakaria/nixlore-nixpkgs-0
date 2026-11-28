From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fcast-receiver: 2.2.1 -> 2.2.4
Date: Sat, 28 Nov 2026 14:24:59 +0000
Message-ID: <594584.patch.02cd48e48cb6@nixpkgs.nixlore.dev>
In-Reply-To: <594584@nixpkgs.nixlore.dev>
References: <594584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594584/commits/02cd48e48cb68b2b1c2c6b6591bf8a3b940e695b
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcast-receiver/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fc/fcast-receiver/package.nix b/pkgs/by-name/fc/fcast-receiver/package.nix
index 5052598e32c7..d650f8a5ebcb 100644
--- a/pkgs/by-name/fc/fcast-receiver/package.nix
+++ b/pkgs/by-name/fc/fcast-receiver/package.nix
@@ -11,21 +11,21 @@
 
 buildNpmPackage rec {
   pname = "fcast-receiver";
-  version = "2.2.1";
+  version = "2.2.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "fcast";
-    rev = "520907fbb8e3103d7eab9d925e572a966f4e74f3";
-    hash = "sha256-5ERnlX4Jw6kv0BSNNA2mnJCYoIQJDuUrZVoKIYuWBYA=";
+    tag = "electron-v${version}";
+    hash = "sha256-pbptK8LvdN2b/3SpRyTXKmMX9bN4mOmOiUsys67Syew=";
   };
 
   sourceRoot = "${src.name}/receivers/electron";
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-EgNpKOjpv7QMsmcVGEpU81UIi/z4vA1S8xXmespx6Ew=";
+  npmDepsHash = "sha256-H05I4gDCZq+pkmynEg88Na7oxuK04G284+G7G1J7HVM=";
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
