From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.drumstick: 2.11.1 -> 2.11.2
Date: Thu, 05 Nov 2026 03:44:22 +0000
Message-ID: <583446.patch.032330b4527f@nixpkgs.nixlore.dev>
In-Reply-To: <583446@nixpkgs.nixlore.dev>
References: <583446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583446/commits/032330b4527fb76f05aa4ecbcd0502e8ac6dd8d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/drumstick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/drumstick/default.nix b/pkgs/development/libraries/drumstick/default.nix
index f89b5313fbe1..c8a6fbbc1fef 100644
--- a/pkgs/development/libraries/drumstick/default.nix
+++ b/pkgs/development/libraries/drumstick/default.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "drumstick";
-  version = "2.11.1";
+  version = "2.11.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/drumstick/${version}/drumstick-${version}.tar.bz2";
-    hash = "sha256-fVN67Kd0hvyPV6hK898b0N3dtAGmGTXotIIVQtFgtnc=";
+    hash = "sha256-fT9TIeFH2NKLC/uQGFBJHmoW0HlGoAt/9qdnpmnQB4c=";
   };
 
   patches = [ ./drumstick-plugins.patch ];
