From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] swh_lv2: fix homepage
Date: Sat, 26 Sep 2026 10:20:31 +0000
Message-ID: <567133.patch.cc13425f74ab@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/cc13425f74ab1bd1e68fc16bbf42fc91c41dd052
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swh_lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swh_lv2/package.nix b/pkgs/by-name/sw/swh_lv2/package.nix
index b8d6427ccfbe..a9588df4f712 100644
--- a/pkgs/by-name/sw/swh_lv2/package.nix
+++ b/pkgs/by-name/sw/swh_lv2/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = "make install-system";
 
   meta = {
-    homepage = "http://plugin.org.uk";
+    homepage = "https://github.com/swh/lv2";
     description = "LV2 version of Steve Harris' SWH plugins";
     longDescription = ''
       SWH plugins include:
