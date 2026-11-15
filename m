From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] proton-wineland-bin: remove redundant attrs
Date: Sun, 15 Nov 2026 00:49:51 +0000
Message-ID: <588412.patch.f4183f436fa6@nixpkgs.nixlore.dev>
In-Reply-To: <588412@nixpkgs.nixlore.dev>
References: <588412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588412/commits/f4183f436fa615bba76a1f4260dc3a3a3e46057b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index b288a0281515..a194ffe410e4 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -9,9 +9,6 @@ mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
   version = "11.0-20261114";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   steamDisplayName = "Proton-Wineland";
 
   variants = {
