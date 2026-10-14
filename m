From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nyt-games: 1.0.0 -> 1.0.1
Date: Wed, 14 Oct 2026 03:57:47 +0000
Message-ID: <573874.patch.a119bdff4f4f@nixpkgs.nixlore.dev>
In-Reply-To: <573874@nixpkgs.nixlore.dev>
References: <573874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573874/commits/a119bdff4f4f77f4bd9650106712e09e3b012585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nyt-games/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nyt-games/default.nix b/pkgs/development/python-modules/nyt-games/default.nix
index 64b65ddeab88..127473394da2 100644
--- a/pkgs/development/python-modules/nyt-games/default.nix
+++ b/pkgs/development/python-modules/nyt-games/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "nyt-games";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-nyt-games";
     tag = "v${version}";
-    hash = "sha256-u0Sc3q+9X47aM4mjNDO5ALqaL1vUujq8L6HFhv2snA4=";
+    hash = "sha256-rHo33aByZrU3xngUiMTgYXWaCM9wk2olW+K+cIh7VkI=";
   };
 
   build-system = [ hatchling ];
