From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] proton-wineland-v3-bin: remove redundant attrs
Date: Sun, 15 Nov 2026 00:49:52 +0000
Message-ID: <588412.patch.d96ac43a4000@nixpkgs.nixlore.dev>
In-Reply-To: <588412@nixpkgs.nixlore.dev>
References: <588412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588412/commits/d96ac43a40005990734ef971b9d0d7a1c6e75b1d
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index ea01caa7a8e1..3afe072c03ef 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -9,9 +9,6 @@ mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
   version = "11.0-20261114";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   steamDisplayName = "Proton-Wineland-v3";
 
   variants = {
