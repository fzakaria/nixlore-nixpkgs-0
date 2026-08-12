From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: 26.08 -> 26.09b1
Date: Wed, 12 Aug 2026 16:54:11 +0000
Message-ID: <551947.patch.8f438f4d04be@nixpkgs.nixlore.dev>
In-Reply-To: <551947@nixpkgs.nixlore.dev>
References: <551947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551947/commits/8f438f4d04be3aebd7329c5aa4b1a0a7b02389de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 5f5119b4d917..30a6a0aef28e 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -37,12 +37,12 @@ let
   yarn-berry = yarn-berry_4;
 
   pname = "anki";
-  version = "26.08";
+  version = "26.09b1";
   rev = "666c2c64d4a1772c03948f5b667438da63ddaa76";
 
-  srcHash = "sha256-0sqtKiMqw7MLXVFSCT1sKX/VO7q5BY63pJP5OnCE2zo=";
-  cargoHash = "sha256-LQ5uD86ZOKXy9vGbTqPBi3Q57PZEjwQkbHR94QAIVMg=";
-  yarnHash = "sha256-bOgiZImraPXR/gVk9MB3o9GScMGvLvdhc9mLAaCA4IE=";
+  srcHash = "sha256-fgY8RB9mV9SNbHvVnY+81u0/fNcUiYzfXAejVa9u7LM=";
+  cargoHash = "sha256-84/BzUce8qGeVolSgWXFqIGFUovqE3eUTYuNBHSXHd4=";
+  yarnHash = "sha256-d4f8U93lKQXui95ea1Z1ZcZwRfNtj/u65Y1mQAdaMaM=";
   pythonDeps =
     with python3Packages;
     [
