From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/42] git-chain: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:23 +0000
Message-ID: <597288.patch.2e718f1e94ef@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/2e718f1e94ef436b27a039dddc1ef50aa0b30d9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24179d60c3dd3cc45851609cfa06ba29926c7f86)
---
 pkgs/by-name/gi/git-chain/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 5105a0f18d20..4962105f88a6 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
-  libz,
+  zlib,
   openssl,
   git,
   nix-update-script,
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    libz
+    zlib
     openssl
   ];
 
