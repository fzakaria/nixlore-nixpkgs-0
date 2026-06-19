From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-prosystem: 0-unstable-2026-05-16 -> 0-unstable-2026-06-27
Date: Fri, 19 Jun 2026 16:46:20 +0000
Message-ID: <533349.patch.51db84f55402@nixpkgs.nixlore.dev>
In-Reply-To: <533349@nixpkgs.nixlore.dev>
References: <533349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533349/commits/51db84f554027ce9a8aa2752c90d2400a23e4bcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-prosystem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-prosystem/package.nix b/pkgs/by-name/hi/highscore-prosystem/package.nix
index 103cfb5760d9..57b3922aa440 100644
--- a/pkgs/by-name/hi/highscore-prosystem/package.nix
+++ b/pkgs/by-name/hi/highscore-prosystem/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-prosystem";
-  version = "0-unstable-2026-05-16";
+  version = "0-unstable-2026-06-27";
 
   src = fetchFromGitLab {
     owner = "highscore-emu";
     repo = "prosystem";
-    rev = "c371e250cc01b8be99955671b93d4e3769535e05";
-    hash = "sha256-XTOOfcJo5/T6JtirG0wH7LTdjBoNzdaxNKqFkhc9RO8=";
+    rev = "8787e0ee4af7234c72811437db974024620d94b3";
+    hash = "sha256-RojEZLPurjBy1o2BUVrr5k7cLsTMn4Dl4+SPrSGpOvA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/highscore";
