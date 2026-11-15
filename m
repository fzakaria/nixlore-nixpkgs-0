From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] proton-cachyos-bin: remove redundant attrs
Date: Sun, 15 Nov 2026 00:49:49 +0000
Message-ID: <588412.patch.5707737a2602@nixpkgs.nixlore.dev>
In-Reply-To: <588412@nixpkgs.nixlore.dev>
References: <588412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588412/commits/5707737a2602ee1ad62dcd03184fa72deb604243
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-cachyos-bin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cachyos-bin/package.nix b/pkgs/by-name/pr/proton-cachyos-bin/package.nix
index 8142cc058346..76b760cf92a5 100644
--- a/pkgs/by-name/pr/proton-cachyos-bin/package.nix
+++ b/pkgs/by-name/pr/proton-cachyos-bin/package.nix
@@ -10,9 +10,6 @@ mkProtonBinDerivation (finalAttrs: {
   pname = "proton-cachyos-bin";
   version = "11.0-20261015";
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   variants = {
     "x86_64-linux" = {
       toolName = "proton-cachyos-${finalAttrs.version}-slr-x86_64";
