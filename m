From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gecode: 6.5.0 -> 6.6.0
Date: Mon, 16 Nov 2026 10:33:44 +0000
Message-ID: <588959.patch.7dad21a9776b@nixpkgs.nixlore.dev>
In-Reply-To: <588959@nixpkgs.nixlore.dev>
References: <588959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588959/commits/7dad21a9776b403a99149abca3dee55778631806
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gecode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gecode/package.nix b/pkgs/by-name/ge/gecode/package.nix
index 1a0f4b3a91da..d38df04cb224 100644
--- a/pkgs/by-name/ge/gecode/package.nix
+++ b/pkgs/by-name/ge/gecode/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gecode";
-  version = "6.5.0";
+  version = "6.6.0";
 
   src = fetchFromGitHub {
     owner = "Gecode";
     repo = "gecode";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-ZUNF2mACMdrxRMFlsf4us7tSOJvfJkY/cqiTL3hd7zM=";
+    hash = "sha256-k9zUA5plo2t7TUHq6FEXfiziY2G9UQu6Zhb9N34+xB4=";
   };
 
   enableParallelBuilding = true;
