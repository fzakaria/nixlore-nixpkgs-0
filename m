From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssdfs-utils: 4.68 -> 4.80
Date: Mon, 06 Apr 2026 07:20:08 +0000
Message-ID: <507194.patch.1c824cb2408e@nixpkgs.nixlore.dev>
In-Reply-To: <507194@nixpkgs.nixlore.dev>
References: <507194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507194/commits/1c824cb2408ee2d70b04d5605de13817535d3241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssdfs-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/ssdfs-utils/package.nix b/pkgs/by-name/ss/ssdfs-utils/package.nix
index 5fc2b0420c55..1acb6a4834d4 100644
--- a/pkgs/by-name/ss/ssdfs-utils/package.nix
+++ b/pkgs/by-name/ss/ssdfs-utils/package.nix
@@ -13,13 +13,13 @@ stdenv.mkDerivation {
   # as ssdfs-utils, not ssdfs-tools.
   pname = "ssdfs-utils";
   # The version is taken from `configure.ac`, there are no tags.
-  version = "4.68";
+  version = "4.80";
 
   src = fetchFromGitHub {
     owner = "dubeyko";
     repo = "ssdfs-tools";
-    rev = "cfcb45f4029bc3caee2a48f54c54bbd7458ecf23";
-    hash = "sha256-qJQ74VowTQNV0WINcq9A0il1gfzsDXZgWXL6YU3/Rcw=";
+    rev = "c9ffb7b623e1ae4952db590ca0dddf214d1ca2ad";
+    hash = "sha256-Y/6/Pp49rYtBOV268G/AcdoPS+mgs3h34tNqgkTLLCI=";
   };
 
   strictDeps = true;
