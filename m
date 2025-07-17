From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatterino7: unpin boost
Date: Thu, 17 Jul 2025 20:09:22 +0000
Message-ID: <426197.patch.c10e91b0f840@nixpkgs.nixlore.dev>
In-Reply-To: <426197@nixpkgs.nixlore.dev>
References: <426197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426197/commits/c10e91b0f84097df635a8cc7ae173f6c754e76d6
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino7/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
index d3fe6ed076f6..bd60c3dc2a5a 100644
--- a/pkgs/by-name/ch/chatterino7/package.nix
+++ b/pkgs/by-name/ch/chatterino7/package.nix
@@ -3,12 +3,10 @@
   chatterino2,
   fetchFromGitHub,
   gitUpdater,
-  boost186,
 }:
 
 (chatterino2.buildChatterino {
   enableAvifSupport = true;
-  boost = boost186;
 }).overrideAttrs
   (
     finalAttrs: _: {
