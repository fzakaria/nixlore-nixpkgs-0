From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.tcpip: 9.0.1 -> 9.0.2
Date: Fri, 27 Nov 2026 17:45:49 +0000
Message-ID: <594276.patch.de7e4463c63a@nixpkgs.nixlore.dev>
In-Reply-To: <594276@nixpkgs.nixlore.dev>
References: <594276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594276/commits/de7e4463c63a38196b408b1196faadec5ea88dc8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tcpip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/tcpip/default.nix b/pkgs/development/ocaml-modules/tcpip/default.nix
index 22aa7b3beed4..cde26fce6ef7 100644
--- a/pkgs/development/ocaml-modules/tcpip/default.nix
+++ b/pkgs/development/ocaml-modules/tcpip/default.nix
@@ -30,11 +30,11 @@
 
 buildDunePackage rec {
   pname = "tcpip";
-  version = "9.0.1";
+  version = "9.0.2";
 
   src = fetchurl {
     url = "https://github.com/mirage/mirage-${pname}/releases/download/v${version}/${pname}-${version}.tbz";
-    hash = "sha256-+sB86YaBHPXj1xNz2StjHMMPvvVI1tohsJFyEtz5CwM=";
+    hash = "sha256-bteI5etaVzXmdNPJaQmWFi8op2Zfm2nlCcODvQr7cMc=";
   };
 
   nativeBuildInputs = [
