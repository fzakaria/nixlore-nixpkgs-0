From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2026-11-20 -> 0-unstable-2026-12-01
Date: Tue, 01 Dec 2026 15:58:06 +0000
Message-ID: <596156.patch.5f142c494de7@nixpkgs.nixlore.dev>
In-Reply-To: <596156@nixpkgs.nixlore.dev>
References: <596156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596156/commits/5f142c494de7608083fb381496cfc07a9388243a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index b2ed18512c47..1083e396a5c9 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -64,13 +64,13 @@
 }:
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2026-11-20";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "9f5530e1bec0e6ad71736c78fbf3acd95b4c1191";
-    hash = "sha256-jtan9bZKqAfIi6JlH9M5MobLbvC8EMnNKsgU1OAh8II=";
+    rev = "8178b1d02e6ccc03ee83144063942600902a4f41";
+    hash = "sha256-CDVvsy/Nug7FNCJ1n9KHQJXVaoVzfzAnIp8zBmgRgz0=";
     fetchSubmodules = true;
   };
 
