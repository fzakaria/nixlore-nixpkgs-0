From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/87] wine-staging: 11.21 -> 11.23
Date: Tue, 01 Dec 2026 15:28:32 +0000
Message-ID: <596149.patch.44764bb13946@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/44764bb13946c5f3756f6570024e9fbabc11ebfc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/wine/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
index 8faf2e820bb0..919d1e3292a6 100644
--- a/pkgs/applications/emulators/wine/sources.nix
+++ b/pkgs/applications/emulators/wine/sources.nix
@@ -151,9 +151,9 @@ rec {
 
   unstable = fetchurl rec {
     # NOTE: Don't forget to change the hash for staging as well.
-    version = "11.21";
+    version = "11.23";
     url = "https://dl.winehq.org/wine/source/11.x/wine-${version}.tar.xz";
-    hash = "sha256-WkD1k0Mtgf06FkbbUD8hzkK4iU1tgMNMOki4hu3FTj0=";
+    hash = "sha256-s+7uiDc4Oz7vtl5blYUaJWjR3FRwLLEAIH3QCCsaIn8=";
 
     patches = [
       # Also look for root certificates at $NIX_SSL_CERT_FILE
@@ -163,7 +163,7 @@ rec {
     # see https://gitlab.winehq.org/wine/wine-staging
     staging = fetchFromGitLab {
       inherit version;
-      hash = "sha256-mIZOoowWL1/wOVw6J/X40Ujxv5Vo4ARv5wEp49Jj0J0=";
+      hash = "sha256-JphzwUoaKzrVhH8Kb5hmATuEoQw0uHnGUKDJg4mK3DM=";
       domain = "gitlab.winehq.org";
       owner = "wine";
       repo = "wine-staging";
