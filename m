From: "dram" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] treewide: drop simple `x86_64-darwin` mentions (#541145)
Date: Tue, 03 Nov 2026 00:14:39 +0000
Message-ID: <582484.patch.5ee9d19fe691@nixpkgs.nixlore.dev>
In-Reply-To: <582484@nixpkgs.nixlore.dev>
References: <582484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582484/commits/5ee9d19fe691b80e17fa4f455971d6e23373b918
X-GitHub-Login: jonasfa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 492ef5cbebd2bd1738553c8d89738009deaad431)
---
 pkgs/by-name/an/android-cli/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
index 2e289159937b..95dd81c5cea8 100644
--- a/pkgs/by-name/an/android-cli/package.nix
+++ b/pkgs/by-name/an/android-cli/package.nix
@@ -14,10 +14,6 @@ let
       url = "https://dl.google.com/android/cli/${version}/linux_x86_64/android-cli";
       hash = "sha256-TmwLwLKqnMCxWwtX8m50KflmisfeG3PjZsBs7z9vccU=";
     };
-    x86_64-darwin = {
-      url = "https://dl.google.com/android/cli/${version}/darwin_x86_64/android-cli";
-      hash = "sha256-ThBobULyevoKlp/22tdUqnBBccX6FbPDNrSwwuK4wnw=";
-    };
     aarch64-darwin = {
       url = "https://dl.google.com/android/cli/${version}/darwin_arm64/android-cli";
       hash = "sha256-E3PC0Ivf6MoYRQu56dSD/49LI8DJZhXL27/o6daH0Sg=";
@@ -75,7 +71,6 @@ stdenv.mkDerivation {
     teams = with teams; [ android ];
     platforms = [
       "x86_64-linux"
-      "x86_64-darwin"
       "aarch64-darwin"
     ];
     mainProgram = "android";
