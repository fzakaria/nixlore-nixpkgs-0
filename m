From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] afflib: 3.7.21 -> 3.7.22
Date: Mon, 08 Sep 2025 06:59:34 +0000
Message-ID: <441130.patch.186bb09d073f@nixpkgs.nixlore.dev>
In-Reply-To: <441130@nixpkgs.nixlore.dev>
References: <441130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441130/commits/186bb09d073f935629b16f81c530f3bcd66a2e11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afflib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/afflib/package.nix b/pkgs/by-name/af/afflib/package.nix
index cee4a263a09c..ce56138d053c 100644
--- a/pkgs/by-name/af/afflib/package.nix
+++ b/pkgs/by-name/af/afflib/package.nix
@@ -13,14 +13,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "3.7.21";
+  version = "3.7.22";
   pname = "afflib";
 
   src = fetchFromGitHub {
     owner = "sshock";
     repo = "AFFLIBv3";
     tag = "v${version}";
-    sha256 = "sha256-CBDkeUzHnRBkLUYl0JuQcVnQWap0l7dAca1deZVoNDM=";
+    sha256 = "sha256-pGInhJQBhFJhft/KfB3J3S9/BVp9D8TZ+uw2CUNVC+Q=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
