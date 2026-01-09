From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixieditor: 2.0.1.18 -> 2.0.1.19
Date: Fri, 09 Jan 2026 10:10:57 +0000
Message-ID: <478351.patch.298a73b31d07@nixpkgs.nixlore.dev>
In-Reply-To: <478351@nixpkgs.nixlore.dev>
References: <478351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478351/commits/298a73b31d0766db25da46fbcb8ed34bfc95e85d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66eafc27ca46987cd7a0a6b4bfcb53cc7901b96a)
---
 pkgs/by-name/pi/pixieditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index c3239695814d..6dc66e05e126 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -44,13 +44,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "pixieditor";
-  version = "2.0.1.18";
+  version = "2.0.1.19";
 
   src = fetchFromGitHub {
     owner = "PixiEditor";
     repo = "PixiEditor";
     tag = finalAttrs.version;
-    hash = "sha256-mGgFr7K9/vs7g6yugmw2QR+PG2/itb048Su4AdkzBNc=";
+    hash = "sha256-gtbgcgTyPmx8wI0XaZ4pC0s7vR7qZBAQonUObQXAQpk=";
     fetchSubmodules = true;
   };
 
