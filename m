From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] luxtorpeda-bin: remove redundant attrs
Date: Sun, 15 Nov 2026 00:49:48 +0000
Message-ID: <588412.patch.dd50ed0025d9@nixpkgs.nixlore.dev>
In-Reply-To: <588412@nixpkgs.nixlore.dev>
References: <588412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588412/commits/dd50ed0025d9a585efd53962469547b2e350739f
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luxtorpeda-bin/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/lu/luxtorpeda-bin/package.nix b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
index 23c58c38fdc6..004ca5559814 100644
--- a/pkgs/by-name/lu/luxtorpeda-bin/package.nix
+++ b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
@@ -9,9 +9,6 @@ mkProtonBinDerivation (finalAttrs: {
   pname = "luxtorpeda-bin";
   version = "77.1.0";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   steamDisplayName = "Luxtorpeda";
 
   variants = {
