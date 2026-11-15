From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] proton-wineland-wow64-bin: remove redundant attrs
Date: Sun, 15 Nov 2026 00:49:53 +0000
Message-ID: <588412.patch.41be224793e5@nixpkgs.nixlore.dev>
In-Reply-To: <588412@nixpkgs.nixlore.dev>
References: <588412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588412/commits/41be224793e5afd9edf8bcbdbbbb5dad25d88fed
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 8b8b54038eb8..3853add6c6fc 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -9,9 +9,6 @@ mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
   version = "11.0-20261114";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   steamDisplayName = "Proton-Wineland-wow64";
 
   variants = {
