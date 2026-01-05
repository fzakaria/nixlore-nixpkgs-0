From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-sdl2: 8.5.0.25111603 -> 8.5.2.26010301
Date: Mon, 05 Jan 2026 11:00:33 +0000
Message-ID: <477108.patch.524f8e558122@nixpkgs.nixlore.dev>
In-Reply-To: <477108@nixpkgs.nixlore.dev>
References: <477108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477108/commits/524f8e5581224eb354e3b690338a54658bbcd159
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-sdl2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
index 10c083d0e91b..7885db98e93f 100644
--- a/pkgs/development/python-modules/pygame-sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame-sdl2/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pygame-sdl2";
-  version = "8.5.0.25111603";
+  version = "8.5.2.26010301";
   pyproject = true;
 
   src = fetchFromGitHub {
