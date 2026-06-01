From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixieditor: 2.1.1.4 -> 2.1.1.5
Date: Mon, 01 Jun 2026 20:59:01 +0000
Message-ID: <526862.patch.c9dcebf45106@nixpkgs.nixlore.dev>
In-Reply-To: <526862@nixpkgs.nixlore.dev>
References: <526862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526862/commits/c9dcebf4510616633917ee994bd51241d58ec3e3
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixieditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 0c2a4e82a9da..7153f6efc502 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -46,13 +46,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "pixieditor";
-  version = "2.1.1.4";
+  version = "2.1.1.5";
 
   src = fetchFromGitHub {
     owner = "PixiEditor";
     repo = "PixiEditor";
     tag = finalAttrs.version;
-    hash = "sha256-veTW5JkjGIgviYpnwSJca8uTATf/bq7hTgj7OrNL8m4=";
+    hash = "sha256-XtDcAnMgNc4Su2hj5OV2SP+LFIAMSfH8h2LLw+VbHok=";
     fetchSubmodules = true;
   };
 
