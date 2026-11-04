From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.krohnkite: Remove pin to nodejs_22
Date: Wed, 04 Nov 2026 04:46:57 +0000
Message-ID: <582987.patch.c4819ca2eca7@nixpkgs.nixlore.dev>
In-Reply-To: <582987@nixpkgs.nixlore.dev>
References: <582987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582987/commits/c4819ca2eca7723b213c086eee13252f61dc4646
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build result is identical with default (currently 24).
---
 pkgs/kde/third-party/krohnkite/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/kde/third-party/krohnkite/default.nix b/pkgs/kde/third-party/krohnkite/default.nix
index 3de2916e8017..9bb6802654d7 100644
--- a/pkgs/kde/third-party/krohnkite/default.nix
+++ b/pkgs/kde/third-party/krohnkite/default.nix
@@ -3,7 +3,6 @@
   nix-update-script,
   buildNpmPackage,
   fetchFromCodeberg,
-  nodejs_22,
   kwin,
   kpackage,
   zip,
@@ -23,8 +22,6 @@ buildNpmPackage (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  nodejs = nodejs_22;
-
   nativeBuildInputs = [
     kpackage
     zip
