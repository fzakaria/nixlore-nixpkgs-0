From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mainsail: 2.18.2 -> 2.19.0
Date: Fri, 28 Aug 2026 07:55:25 +0000
Message-ID: <557287.patch.389b7f633cea@nixpkgs.nixlore.dev>
In-Reply-To: <557287@nixpkgs.nixlore.dev>
References: <557287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557287/commits/389b7f633cea9c8272452a4240d6e01e30f911c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mainsail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mainsail/package.nix b/pkgs/by-name/ma/mainsail/package.nix
index 5d995e4d4ef0..6dcfae1f7be3 100644
--- a/pkgs/by-name/ma/mainsail/package.nix
+++ b/pkgs/by-name/ma/mainsail/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "mainsail";
-  version = "2.18.2";
+  version = "2.19.0";
 
   src = fetchFromGitHub {
     owner = "mainsail-crew";
     repo = "mainsail";
     rev = "v${version}";
-    hash = "sha256-Djw5wwVflhU9G99GLUNO0a6wDZTB4y/yBqRruUJZQis=";
+    hash = "sha256-LAwyC1r0I14rj3drtpIjHPn053tf/2fygEJJDrm56M4=";
   };
 
-  npmDepsHash = "sha256-fQnAVwBME4oJ15sOmZAr4qwxSpA5qqr8zJxEsVVGwSg=";
+  npmDepsHash = "sha256-v0jUmMmvm1fLUmUpqqXE8DvLc/1WGjYm9UTB9jx+KrM=";
 
   nodejs = nodejs_22;
 
