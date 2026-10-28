From: "icewithcola" <me@kagurach.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whistle: 2.10.2 -> 2.10.13
Date: Wed, 28 Oct 2026 04:45:01 +0000
Message-ID: <579922.patch.b0e6466af464@nixpkgs.nixlore.dev>
In-Reply-To: <579922@nixpkgs.nixlore.dev>
References: <579922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579922/commits/b0e6466af464f30afe6da1f9a39dd0a94f87c10f
X-GitHub-Login: icewithcola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whistle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whistle/package.nix b/pkgs/by-name/wh/whistle/package.nix
index 55cdb6698a9b..3bd15aa851c8 100644
--- a/pkgs/by-name/wh/whistle/package.nix
+++ b/pkgs/by-name/wh/whistle/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "whistle";
-  version = "2.10.2";
+  version = "2.10.13";
 
   src = fetchFromGitHub {
     owner = "avwo";
     repo = "whistle";
     rev = "v${version}";
-    hash = "sha256-Rql8aSUVZiKbLOZFpIN8GCadloeNcab84mrRJzopV6k=";
+    hash = "sha256-k7GgOy/shHa/iyUn0QsyODuULdNAkFoCtAyO4HuSIrU=";
   };
 
-  npmDepsHash = "sha256-uY6a4suEPSwWtZTs4gutd38gwm+9Tef6LX+GPoqUQrA=";
+  npmDepsHash = "sha256-wV4iOe9nXrJx+1tYF0zYF+VsnHdq0ZHiSsC6D9zhvvY=";
 
   dontNpmBuild = true;
 
