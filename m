From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ndisc6: 1.0.8 -> 1.0.9
Date: Mon, 05 Oct 2026 12:50:20 +0000
Message-ID: <570505.patch.0670dc550dc3@nixpkgs.nixlore.dev>
In-Reply-To: <570505@nixpkgs.nixlore.dev>
References: <570505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570505/commits/0670dc550dc377f240d39501296ce474a63ee324
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndisc6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nd/ndisc6/package.nix b/pkgs/by-name/nd/ndisc6/package.nix
index 6a9f22e6958b..34ab863f1394 100644
--- a/pkgs/by-name/nd/ndisc6/package.nix
+++ b/pkgs/by-name/nd/ndisc6/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ndisc6";
-  version = "1.0.8";
+  version = "1.0.9";
 
   src = fetchurl {
     url = "https://www.remlab.net/files/ndisc6/ndisc6-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Hy+y3BFydwqloJ05c4pE2LdTzF4uJeMGynhoL5/qC08=";
+    hash = "sha256-H9zS8qvIpp8YJjGlOQLQcg/IsAcD4tkTHa2rfjJ/R4s=";
   };
 
   buildInputs = [ perl ];
