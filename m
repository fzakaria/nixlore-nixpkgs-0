From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygame-sdl2: 8.4.0.25071206 -> 8.5.0.25111603
Date: Thu, 04 Dec 2025 15:54:50 +0000
Message-ID: <467859.patch.180d3819583c@nixpkgs.nixlore.dev>
In-Reply-To: <467859@nixpkgs.nixlore.dev>
References: <467859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467859/commits/180d3819583c30083e60f6955d9aae42086d2df5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygame-sdl2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pygame-sdl2/default.nix b/pkgs/development/python-modules/pygame-sdl2/default.nix
index 273a79e04a9a..10c083d0e91b 100644
--- a/pkgs/development/python-modules/pygame-sdl2/default.nix
+++ b/pkgs/development/python-modules/pygame-sdl2/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pygame-sdl2";
-  version = "8.4.0.25071206";
+  version = "8.5.0.25111603";
   pyproject = true;
 
   src = fetchFromGitHub {
