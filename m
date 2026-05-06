From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-prosystem: 0-unstable-2025-12-27 -> 0-unstable-2026-05-16
Date: Wed, 06 May 2026 10:52:27 +0000
Message-ID: <517267.patch.d0c7334ad604@nixpkgs.nixlore.dev>
In-Reply-To: <517267@nixpkgs.nixlore.dev>
References: <517267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517267/commits/d0c7334ad6041d16ee5da989f70cd39a2ae208a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-prosystem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-prosystem/package.nix b/pkgs/by-name/hi/highscore-prosystem/package.nix
index 278d6b4d670e..103cfb5760d9 100644
--- a/pkgs/by-name/hi/highscore-prosystem/package.nix
+++ b/pkgs/by-name/hi/highscore-prosystem/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-prosystem";
-  version = "0-unstable-2025-12-27";
+  version = "0-unstable-2026-05-16";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "prosystem";
-    rev = "44d86957d9377fdc1650c8cdaafbf7e2e2671827";
-    hash = "sha256-vxgh819XwI6rjoI7WwUEPx0PVpb58+MIOhCINQKom0Q=";
+    rev = "c371e250cc01b8be99955671b93d4e3769535e05";
+    hash = "sha256-XTOOfcJo5/T6JtirG0wH7LTdjBoNzdaxNKqFkhc9RO8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
