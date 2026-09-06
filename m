From: "Diego" <diego@strebel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprime: fix download url
Date: Sun, 06 Sep 2026 17:15:55 +0000
Message-ID: <560608.patch.31e4ed62b474@nixpkgs.nixlore.dev>
In-Reply-To: <560608@nixpkgs.nixlore.dev>
References: <560608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560608/commits/31e4ed62b474199e6713484897b8ab92728ab250
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprime/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mprime/package.nix b/pkgs/by-name/mp/mprime/package.nix
index e059e845eff1..849f610662a0 100644
--- a/pkgs/by-name/mp/mprime/package.nix
+++ b/pkgs/by-name/mp/mprime/package.nix
@@ -34,10 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "31.04b02";
 
   src = fetchzip {
-    url = "https://download.mersenne.ca/gimps/v31/31.04/p95v${
-      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
-    }.source.zip";
+    url = "https://drive.usercontent.google.com/download?id=1a_r8Ap-5tcV4USD_FyKsksRThkH1jbBC&export=download&confirm=t";
     hash = "sha256-W8ic709bgm9KbVxe1fvIEC8J8LrwwMfAajX1bKhv6EM=";
+    extension = "zip";
     stripRoot = false;
   };
 
