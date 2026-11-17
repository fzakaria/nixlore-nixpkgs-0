From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: 5.0.9 -> 5.0.10
Date: Tue, 17 Nov 2026 16:14:13 +0000
Message-ID: <589573.patch.9acae3f29be2@nixpkgs.nixlore.dev>
In-Reply-To: <589573@nixpkgs.nixlore.dev>
References: <589573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589573/commits/9acae3f29be27ae418e9dfe77d4c77a0cb3c0b50
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/node-red/node-red/blob/5.0.10/CHANGELOG.md
---
 pkgs/by-name/no/node-red/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
index b4f7bfff7e68..fc3efde5471a 100644
--- a/pkgs/by-name/no/node-red/package.nix
+++ b/pkgs/by-name/no/node-red/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage rec {
   pname = "node-red";
-  version = "5.0.9";
+  version = "5.0.10";
 
   src = fetchFromGitHub {
     owner = "node-red";
     repo = "node-red";
     tag = version;
-    hash = "sha256-Q4cv9pIyJ6kjGgIZWQxICgrFR2/hO/YgMAAw/8H8rDo=";
+    hash = "sha256-SkKFWk0mh+NbNWIr7EfivBtIOGhKl8ennE136txF6Sc=";
   };
 
-  npmDepsHash = "sha256-2gL6bR6L7DQ6YBQ8TQJj48gE3RvtX0r66a966ylusIw=";
+  npmDepsHash = "sha256-nDnHbnKdQblGu4Wb6eL5g6ulqCxATnkuI4BNMRDs6ak=";
 
   postPatch =
     let
