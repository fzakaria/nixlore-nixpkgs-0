From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-sdl2: 8.5.2.26010301 -> 8.5.3.26051504
Date: Sun, 17 May 2026 04:49:19 +0000
Message-ID: <521155.patch.c4d39bf289eb@nixpkgs.nixlore.dev>
In-Reply-To: <521155@nixpkgs.nixlore.dev>
References: <521155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521155/commits/c4d39bf289eb820a22b7fc9fbdce4a5f641489de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-sdl2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
index 7885db98e93f..ce90d851d4c1 100644
--- a/pkgs/development/python-modules/pygame-sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame-sdl2/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pygame-sdl2";
-  version = "8.5.2.26010301";
+  version = "8.5.3.26051504";
   pyproject = true;
 
   src = fetchFromGitHub {
