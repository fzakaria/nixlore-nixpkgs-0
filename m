From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel-launcher: 9.0.6 -> 9.1.0
Date: Fri, 04 Dec 2026 18:38:47 +0000
Message-ID: <597601.patch.97bb8a185473@nixpkgs.nixlore.dev>
In-Reply-To: <597601@nixpkgs.nixlore.dev>
References: <597601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597601/commits/97bb8a1854734cffcfe65223c958d8e5602eae69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel-launcher/package.nix           | 4 ++--
 pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
index 1c9d3c0c0330..070add6829fe 100644
--- a/pkgs/by-name/pa/parallel-launcher/package.nix
+++ b/pkgs/by-name/pa/parallel-launcher/package.nix
@@ -55,13 +55,13 @@ stdenv.mkDerivation (
   in
   {
     pname = "parallel-launcher";
-    version = "9.0.6"; # Check ./parallel-n64-next.nix for updates when updating, too
+    version = "9.1.0"; # Check ./parallel-n64-next.nix for updates when updating, too
 
     src = fetchFromGitLab {
       owner = "parallel-launcher";
       repo = "parallel-launcher";
       tag = reformatVersion finalAttrs.version;
-      hash = "sha256-7MmKkKkKHMhfjjCPYFYAay27cqccEv+U9abSHi5SU74=";
+      hash = "sha256-v6xZWWEVfJO+6xycLECab6njK3pwZtFO7Gg5hoxXQ5s=";
     };
 
     patches =
diff --git a/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix b/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
index ed6d17457f6d..7e08f5034b97 100644
--- a/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
+++ b/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
@@ -15,13 +15,13 @@ in
 # Based on the libretro parallel-n64 derivation with slight tweaks
 libretro.mkLibretroCore (finalAttrs: {
   core = "parallel-n64-next";
-  version = "2.28.0";
+  version = "2.29.0";
 
   src = fetchFromGitLab {
     owner = "parallel-launcher";
     repo = "parallel-n64";
     tag = reformatVersion finalAttrs.version;
-    hash = "sha256-o5zF100TzAO7XQXau4rglr1rO+roJao43SSFhYPCPO0=";
+    hash = "sha256-FrBjtsRhWEhXihBckTfhI89ONK7M3krQ3fEWwvgo10o=";
   };
 
   extraNativeBuildInputs = [
