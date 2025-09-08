From: "Nico Pulido-Mateo" <13149442+npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: 1.11.5 -> 1.11.7
Date: Mon, 08 Sep 2025 21:31:27 +0000
Message-ID: <441310.patch.eb12bbc96bd6@nixpkgs.nixlore.dev>
In-Reply-To: <441310@nixpkgs.nixlore.dev>
References: <441310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441310/commits/eb12bbc96bd66eb97d2651004f02d959bcd0d16f
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index 9cf0bde5ae6c..fb3b5a5ae620 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -22,13 +22,13 @@
 
 let
   pname = "typora";
-  version = "1.11.5";
+  version = "1.11.7";
   src = fetchurl {
     urls = [
       "https://download.typora.io/linux/typora_${version}_amd64.deb"
       "https://downloads.typoraio.cn/linux/typora_${version}_amd64.deb"
     ];
-    hash = "sha256-CpUF8pRLzR3RzFD85Cobbmo3BInaeCee0NWKsmelPGs=";
+    hash = "sha256-pIbOfhqY0ksJyEJRuIv3eHepIyYNwiZ2XcaiQMyg36w=";
   };
 
   typoraBase = stdenv.mkDerivation {
