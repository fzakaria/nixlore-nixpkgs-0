From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: 0-unstable-2026-10-12 -> 0-unstable-2026-11-14
Date: Tue, 10 Nov 2026 04:25:21 +0000
Message-ID: <585909.patch.43469529fb10@nixpkgs.nixlore.dev>
In-Reply-To: <585909@nixpkgs.nixlore.dev>
References: <585909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585909/commits/43469529fb109a1ab73832f71b4852bd31b048a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 303d1a5186df..baabce8bf91a 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -24,13 +24,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2026-10-12";
+  version = "0-unstable-2026-11-14";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "3aa7ce0c084089def7e721d7eb8ab091ab95318e";
-    hash = "sha256-ftMuLarmov/dDKL2Q8SDLZhUmgIQcDJDZkkxSoOW7/M=";
+    rev = "cf6a88fe6a256acc097245810f8d3b8a9f9ab977";
+    hash = "sha256-kE4y7xseeW89APZs3Sn6vwhGrh0Nsx1b3yx4cg3B8iA=";
   };
 
   enableParallelBuilding = true;
