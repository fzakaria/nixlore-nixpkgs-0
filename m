From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yasm: enable strictDeps, enable structuredAttrs
Date: Sun, 08 Nov 2026 00:00:05 +0000
Message-ID: <584754.patch.0b57ad5b1690@nixpkgs.nixlore.dev>
In-Reply-To: <584754@nixpkgs.nixlore.dev>
References: <584754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584754/commits/0b57ad5b1690985fb7250cf679d18022894be308
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yasm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ya/yasm/package.nix b/pkgs/by-name/ya/yasm/package.nix
index a94373e558f8..30122729d739 100644
--- a/pkgs/by-name/ya/yasm/package.nix
+++ b/pkgs/by-name/ya/yasm/package.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://www.tortall.net/projects/yasm/";
     description = "Complete rewrite of the NASM assembler";
