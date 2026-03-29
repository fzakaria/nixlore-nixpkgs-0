From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wipeout-rewrite: 0-unstable-2026-03-17 -> 0-unstable-2026-03-21
Date: Sun, 29 Mar 2026 02:23:27 +0000
Message-ID: <504567.patch.574a4a61c0ef@nixpkgs.nixlore.dev>
In-Reply-To: <504567@nixpkgs.nixlore.dev>
References: <504567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504567/commits/574a4a61c0eff223638a328971132684e4cdcef5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipeout-rewrite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
index d8b30287bc12..9d364f7f1737 100644
--- a/pkgs/by-name/wi/wipeout-rewrite/package.nix
+++ b/pkgs/by-name/wi/wipeout-rewrite/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wipeout-rewrite";
-  version = "0-unstable-2026-03-17";
+  version = "0-unstable-2026-03-21";
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "wipeout-rewrite";
-    rev = "55fd79749ea69d8dce99326830cb0c5097994bca";
-    hash = "sha256-2LzlAx9cNye/ZE0+8ZMWTdEJEGhTnXJrSLhryvfqRqo=";
+    rev = "ac9d0aca74fbe62e3f5cdddd91863754c5379a0b";
+    hash = "sha256-35+P37pLIa2rx5Q4bJAdZR4LAYUhewcxZ9xtdj77t0Y=";
   };
 
   enableParallelBuilding = true;
