From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt: 2.0.9 -> 2.0.10
Date: Mon, 05 Oct 2026 09:04:47 +0000
Message-ID: <570442.patch.099786474aa0@nixpkgs.nixlore.dev>
In-Reply-To: <570442@nixpkgs.nixlore.dev>
References: <570442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570442/commits/099786474aa083366716984afff6afe8b4cbb628
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 148b6b0c30ee..0d3f89699171 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sbt";
-  version = "2.0.9";
+  version = "2.0.10";
 
   src = fetchurl {
     url = "https://github.com/sbt/sbt/releases/download/v${finalAttrs.version}/sbt-${finalAttrs.version}.tgz";
-    hash = "sha256-NRCH+1rQ2LJx8htMb45JEsj22/geHQb+IVuxZfFGaLM=";
+    hash = "sha256-eD/gwnhWTmf70U7KqazmuUM8+OzgrY9QrUNsskYiEFw=";
   };
 
   # This is baked into conf/sbtopts below, so it is the JDK every sbt
