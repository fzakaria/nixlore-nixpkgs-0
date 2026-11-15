From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] proton-rtsp-bin: remove redundant attrs
Date: Sun, 15 Nov 2026 00:49:50 +0000
Message-ID: <588412.patch.0ac9072f2021@nixpkgs.nixlore.dev>
In-Reply-To: <588412@nixpkgs.nixlore.dev>
References: <588412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588412/commits/0ac9072f2021f2fd8bdb460cd1e7dab0cd33ba17
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-rtsp-bin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-rtsp-bin/package.nix b/pkgs/by-name/pr/proton-rtsp-bin/package.nix
index 3a85d2eb17db..61d716ad8d09 100644
--- a/pkgs/by-name/pr/proton-rtsp-bin/package.nix
+++ b/pkgs/by-name/pr/proton-rtsp-bin/package.nix
@@ -10,9 +10,6 @@ mkProtonBinDerivation (finalAttrs: {
   pname = "proton-rtsp-bin";
   version = "11.0-20260609-4";
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   variants = {
     "x86_64-linux" = {
       toolName = "proton-rtsp-${finalAttrs.version}";
