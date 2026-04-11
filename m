From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-mupen64plus: 0-unstable-2026-01-05 -> 0-unstable-2026-04-10
Date: Sat, 11 Apr 2026 14:35:45 +0000
Message-ID: <508987.patch.267f1c712e8d@nixpkgs.nixlore.dev>
In-Reply-To: <508987@nixpkgs.nixlore.dev>
References: <508987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508987/commits/267f1c712e8ddad0fcd61b71a4f21c34cd5d12d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-mupen64plus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-mupen64plus/package.nix b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
index 8ec714a8f5f8..326b0005d161 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-mupen64plus";
-  version = "0-unstable-2026-01-05";
+  version = "0-unstable-2026-04-10";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "mupen64plus-highscore";
-    rev = "84f913ed4433f37b8a990cace2f9e1cfb641e2dc";
-    hash = "sha256-Afrb7WUw5QeST/NRM06UIyUTzxvrGqayFneaXjAw6aM=";
+    rev = "867c94907cd47f4843f3c8bddd371166c460ba8b";
+    hash = "sha256-hnDhyYcKkKh0mvksAOJOLYnyp5gNCk38dxMBT/1ItLQ=";
   };
 
   postPatch = ''
