From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.40.02 -> 6.40.04
Date: Tue, 01 Sep 2026 00:28:57 +0000
Message-ID: <558633.patch.e48297178f04@nixpkgs.nixlore.dev>
In-Reply-To: <558633@nixpkgs.nixlore.dev>
References: <558633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558633/commits/e48297178f04a658cc2d31554a76ba2c9b49a8a4
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/root/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index e4f70c7761a7..98b2b598bf8d 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${finalAttrs.version}.source.tar.gz";
-    hash = "sha256-9jHuvuPb6hKPFBX0t4T16DY3orQxGTvOdfEDhfce/FY=";
+    hash = "sha256-RK2iU7GTXTS2gBIiIy1Qcx/nxePLz6tHc0yFAxz75NM=";
   };
 
   clad_src = fetchFromGitHub {
