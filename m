From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.crowbar: 0.2.1 -> 0.2.2
Date: Fri, 21 Nov 2025 13:00:39 +0000
Message-ID: <463739.patch.c62a8d99da5d@nixpkgs.nixlore.dev>
In-Reply-To: <463739@nixpkgs.nixlore.dev>
References: <463739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463739/commits/c62a8d99da5d5b26f574e83060aed600d4b913f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/crowbar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/crowbar/default.nix b/pkgs/development/ocaml-modules/crowbar/default.nix
index 045df90d775d..c008e07f2b50 100644
--- a/pkgs/development/ocaml-modules/crowbar/default.nix
+++ b/pkgs/development/ocaml-modules/crowbar/default.nix
@@ -16,13 +16,13 @@
 
 buildDunePackage rec {
   pname = "crowbar";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "stedolan";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-0jjwiOZ9Ut+dv5Iw4xNvf396WTehT1VClxY9VHicw4U=";
+    sha256 = "sha256-KGDOm9PMymFwyHoe7gp+rl+VxbbkLvnb8ypTXbImSgs=";
   };
 
   minimalOCamlVersion = "4.08";
