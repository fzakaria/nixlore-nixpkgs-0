From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coconut: use python313
Date: Fri, 04 Dec 2026 05:03:29 +0000
Message-ID: <597339.patch.9f08ea4e8826@nixpkgs.nixlore.dev>
In-Reply-To: <597339@nixpkgs.nixlore.dev>
References: <597339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597339/commits/9f08ea4e882679d049df705ff6e5eb9e331b3d9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b925fcfdbd86f6d4fdcd2cc7ac54b20d77df062)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0191d4a9eb87..9cce570b706a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1295,7 +1295,7 @@ with pkgs;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
-  coconut = with python312Packages; toPythonApplication coconut;
+  coconut = with python313Packages; toPythonApplication coconut;
 
   corsair = with python3Packages; toPythonApplication corsair-scan;
 
