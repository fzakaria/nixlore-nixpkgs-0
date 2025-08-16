From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-08-08 -> 0-unstable-2025-08-15
Date: Sat, 16 Aug 2025 12:39:49 +0000
Message-ID: <434223.patch.50126a491d7a@nixpkgs.nixlore.dev>
In-Reply-To: <434223@nixpkgs.nixlore.dev>
References: <434223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434223/commits/50126a491d7add03e52019061f3102487360344c
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 6d3dfa0eab3f..78151af5cc2b 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -17,12 +17,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-08-08";
+  version = "0-unstable-2025-08-15";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "429b76581cd3b63ba5e51be8fd543d4a0ca98f6a";
-    hash = "sha256-0A+BGq6+NR78bbCtPDqeG227phLm7/tuompUkdt2+6U=";
+    rev = "f42ddd35b77a47bf11078096871a25a13d46a596";
+    hash = "sha256-OomKQ61KvOMxQ2InwFLIZqoyQ8bMV0S0nx67gREt97g=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
