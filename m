From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt: 2.0.8 -> 2.0.9
Date: Mon, 14 Sep 2026 15:27:02 +0000
Message-ID: <563256.patch.117b5605b343@nixpkgs.nixlore.dev>
In-Reply-To: <563256@nixpkgs.nixlore.dev>
References: <563256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563256/commits/117b5605b3439cd36fcbf4653e2c27fbbd742489
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 1db44f95f921..148b6b0c30ee 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "2.0.8";
+  version = "2.0.9";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-QMKjF4bTaihvDZ6L/fURgeVAjE+Z6rhVVuK81eEuq0Q=";
+    hash = "sha256-NRCH+1rQ2LJx8htMb45JEsj22/geHQb+IVuxZfFGaLM=";
   };
 
   # This is baked into conf/sbtopts below, so it is the JDK every sbt
