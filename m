From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtermcontrol: 3.10 -> 3.11
Date: Sun, 30 Aug 2026 00:35:27 +0000
Message-ID: <557858.patch.ababcadff773@nixpkgs.nixlore.dev>
In-Reply-To: <557858@nixpkgs.nixlore.dev>
References: <557858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557858/commits/ababcadff7734eb7c77286d18b8b543c0972f315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtermcontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xt/xtermcontrol/package.nix b/pkgs/by-name/xt/xtermcontrol/package.nix
index 31fa41c84f95..8f68782c0f15 100644
--- a/pkgs/by-name/xt/xtermcontrol/package.nix
+++ b/pkgs/by-name/xt/xtermcontrol/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.10";
+  version = "3.11";
   pname = "xtermcontrol";
 
   src = fetchurl {
     url = "https://thrysoee.dk/xtermcontrol/xtermcontrol-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-Prl7HZ2KrhutT+LEHKOj27ENLWfmykWZqh9jGkBQPe4=";
+    sha256 = "sha256-SeptPtoNvPh1Njdjzv4YGM5nhrmRAlXqZB2Xhr2v1Ew=";
   };
 
   meta = {
