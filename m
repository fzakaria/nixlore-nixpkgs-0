From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wipeout-rewrite: 0-unstable-2026-03-31 -> 0-unstable-2026-06-02
Date: Fri, 05 Jun 2026 03:42:46 +0000
Message-ID: <528206.patch.accaddb7907a@nixpkgs.nixlore.dev>
In-Reply-To: <528206@nixpkgs.nixlore.dev>
References: <528206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528206/commits/accaddb7907a8f19b3dbdce8bc9bb3c9adb542fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipeout-rewrite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wipeout-rewrite/package.nix b/pkgs/by-name/wi/wipeout-rewrite/package.nix
index a06d40a08bc7..4116327891f8 100644
--- a/pkgs/by-name/wi/wipeout-rewrite/package.nix
+++ b/pkgs/by-name/wi/wipeout-rewrite/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "wipeout-rewrite";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-06-02";
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "wipeout-rewrite";
-    rev = "836619aaad75a5881ce7552a33093996eb932dcd";
-    hash = "sha256-pGrX/jGYw+er9mbSO/N4Urxte9j1StI/7op7E0ZlMPs=";
+    rev = "bf7c8251700560978c470267834e61dd0defd458";
+    hash = "sha256-+5YQrzK0NbAu0iWYpMuFhDxtKYMDJ3D6CQdZ7IFkjMQ=";
   };
 
   enableParallelBuilding = true;
