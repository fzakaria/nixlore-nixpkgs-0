From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emem: 0.2.50 -> 0.2.51
Date: Tue, 16 Dec 2025 00:43:55 +0000
Message-ID: <471209.patch.ec01ccaf13f1@nixpkgs.nixlore.dev>
In-Reply-To: <471209@nixpkgs.nixlore.dev>
References: <471209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471209/commits/ec01ccaf13f1d2c94166cf50fe0f179b88103784
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emem/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emem/package.nix b/pkgs/by-name/em/emem/package.nix
index f628f209a29d..ce4eb63470a0 100644
--- a/pkgs/by-name/em/emem/package.nix
+++ b/pkgs/by-name/em/emem/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "emem";
-  version = "0.2.50";
+  version = "0.2.51";
 
   inherit jdk;
 
   src = fetchurl {
     url = "https://github.com/ebzzry/${pname}/releases/download/v${version}/${pname}.jar";
-    sha256 = "18x3s3jrph8k3pc75jgwkfqazygpsx93zjxx68zms58my17cybh1";
+    sha256 = "sha256-5esdlQtA+Q+x4GDr1F1eedcuDkO1+EkTR/jLTC9P4c4=";
   };
 
   dontUnpack = true;
