From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mprisify: 1.0.0 -> 1.0.1
Date: Fri, 06 Mar 2026 10:37:03 +0000
Message-ID: <497171.patch.102be9db8e24@nixpkgs.nixlore.dev>
In-Reply-To: <497171@nixpkgs.nixlore.dev>
References: <497171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497171/commits/102be9db8e24ee381b1c1e214ef3603c1c3a8ee8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mprisify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mprisify/default.nix b/pkgs/development/python-modules/mprisify/default.nix
index bf91f8e449f2..9fb239d856ed 100644
--- a/pkgs/development/python-modules/mprisify/default.nix
+++ b/pkgs/development/python-modules/mprisify/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "mprisify";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "zehkira";
     repo = "mprisify";
     tag = "v${version}";
-    hash = "sha256-05i3N61cqRgGaBjYOEhxeCSV2wDh9yMaXTvEZ/JGrZo=";
+    hash = "sha256-ir/zv6GGU1TMPoUB05oqWUNt4eEcFzfQ9gShlKYdUfc=";
   };
 
   build-system = [ setuptools ];
