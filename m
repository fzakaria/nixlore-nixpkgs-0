From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] mill: add changelog to meta
Date: Fri, 14 Aug 2026 21:09:03 +0000
Message-ID: <552787.patch.627407680bf6@nixpkgs.nixlore.dev>
In-Reply-To: <552787@nixpkgs.nixlore.dev>
References: <552787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552787/commits/627407680bf64ac3e585d83ab5c50ffda852e165
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/mi/mill/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 9f8233dd0f97..10c0867f85df 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -112,6 +112,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     homepage = "https://com-lihaoyi.github.io/mill/";
+    changelog = "https://github.com/com-lihaoyi/mill/releases/tag/${version}";
     license = lib.licenses.mit;
     description = "Build tool for Scala, Java and more";
     mainProgram = "mill";
