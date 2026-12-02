From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magic-vlsi: drop leaveDotGit
Date: Wed, 02 Dec 2026 20:43:36 +0000
Message-ID: <596798.patch.698a4046e59c@nixpkgs.nixlore.dev>
In-Reply-To: <596798@nixpkgs.nixlore.dev>
References: <596798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596798/commits/698a4046e59c4bc93a981cd26606617b704f2d23
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/ma/magic-vlsi/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index 81f89283dfe2..5aa42fad6b55 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitMinimal,
   python3,
   m4,
   cairo,
@@ -25,15 +24,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = finalAttrs.version;
-    hash = "sha256-9cX28Ik/KKwWYArMdWuXqJNg5EKkePQ8dowuFGZgMrY=";
-    leaveDotGit = true;
+    hash = "sha256-ABCuH6ijZYOaa8VE+2sNSJ7hW/mzB5HoMifg2Zt9P/Q=";
   };
 
   hardeningDisable = [ "fortify" ];
 
   nativeBuildInputs = [
     python3
-    gitMinimal
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
