From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] fairymax: use https for sources
Date: Wed, 04 Mar 2026 13:14:58 +0000
Message-ID: <496560.patch.e3b74d27198d@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/e3b74d27198df18f9247e29f25e539b685506db9
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/fa/fairymax/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fairymax/package.nix b/pkgs/by-name/fa/fairymax/package.nix
index a28e8eed65ca..e07a806b99a6 100644
--- a/pkgs/by-name/fa/fairymax/package.nix
+++ b/pkgs/by-name/fa/fairymax/package.nix
@@ -9,12 +9,12 @@ stdenv.mkDerivation rec {
   version = "4.8";
 
   src = fetchurl {
-    url = "http://home.hccnet.nl/h.g.muller/fmax4_8w.c";
+    url = "https://home.hccnet.nl/h.g.muller/fmax4_8w.c";
     hash = "sha256-ikn+CA5lxtDYSDT+Nsv1tfORhKW6/vlmHcGAT9SFfQc=";
   };
 
   ini = fetchurl {
-    url = "http://home.hccnet.nl/h.g.muller/fmax.ini";
+    url = "https://home.hccnet.nl/h.g.muller/fmax.ini";
     hash = "sha256-lh2ivXx4jNdWn3pT1WKKNEvkVQ31JfdDx+vqNx44nf8=";
   };
 
