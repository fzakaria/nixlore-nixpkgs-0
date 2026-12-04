From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coconut: use python313
Date: Fri, 04 Dec 2026 05:03:17 +0000
Message-ID: <597338.patch.01af4dfce538@nixpkgs.nixlore.dev>
In-Reply-To: <597338@nixpkgs.nixlore.dev>
References: <597338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597338/commits/01af4dfce538ddfb03185a27edb3de3e8389d5d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b925fcfdbd86f6d4fdcd2cc7ac54b20d77df062)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b942cd0bfbed..7befc6e220d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1436,7 +1436,7 @@ with pkgs;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
-  coconut = with python312Packages; toPythonApplication coconut;
+  coconut = with python313Packages; toPythonApplication coconut;
 
   corsair = with python3Packages; toPythonApplication corsair-scan;
 
