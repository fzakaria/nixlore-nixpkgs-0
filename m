From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whistle: 2.10.2 -> 2.10.10
Date: Tue, 16 Jun 2026 01:06:40 +0000
Message-ID: <532151.patch.ca6c67a3408b@nixpkgs.nixlore.dev>
In-Reply-To: <532151@nixpkgs.nixlore.dev>
References: <532151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532151/commits/ca6c67a3408bbebb7349c0cdd5bd3a8c5fd855b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whistle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whistle/package.nix b/pkgs/by-name/wh/whistle/package.nix
index 55cdb6698a9b..a63d2964668e 100644
--- a/pkgs/by-name/wh/whistle/package.nix
+++ b/pkgs/by-name/wh/whistle/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "whistle";
-  version = "2.10.2";
+  version = "2.10.10";
 
   src = fetchFromGitHub {
     owner = "avwo";
     repo = "whistle";
     rev = "v${version}";
-    hash = "sha256-Rql8aSUVZiKbLOZFpIN8GCadloeNcab84mrRJzopV6k=";
+    hash = "sha256-wy4+Ya/UqnaIwgHN+nIAMpOv0FFXkeSK90vViWjQpr8=";
   };
 
-  npmDepsHash = "sha256-uY6a4suEPSwWtZTs4gutd38gwm+9Tef6LX+GPoqUQrA=";
+  npmDepsHash = "sha256-hcPkCC9AuM4vCTZorZ4SSfrRmCaDC3wNs5jjLyTWcSM=";
 
   dontNpmBuild = true;
 
