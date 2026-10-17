From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: 0-unstable-2026-10-01 -> 0-unstable-2026-10-12
Date: Sat, 17 Oct 2026 00:23:21 +0000
Message-ID: <575050.patch.a4bc8d1e07b7@nixpkgs.nixlore.dev>
In-Reply-To: <575050@nixpkgs.nixlore.dev>
References: <575050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575050/commits/a4bc8d1e07b7eb984287f96781c435c1fae5fb0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 35457f03b02d..303d1a5186df 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2026-10-01";
+  version = "0-unstable-2026-10-12";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "5109190b17d47a4ce5ae8faa84276b0a710b611a";
-    hash = "sha256-GIl9bWj7nJzJwu8WlglGdtZlaQsRNrUwiCf+UMKkPOk=";
+    rev = "3aa7ce0c084089def7e721d7eb8ab091ab95318e";
+    hash = "sha256-ftMuLarmov/dDKL2Q8SDLZhUmgIQcDJDZkkxSoOW7/M=";
   };
 
   enableParallelBuilding = true;
