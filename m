From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pgsolver: 4.4 -> 4.5
Date: Sun, 06 Dec 2026 14:27:59 +0000
Message-ID: <598325.patch.2f88dcc506f5@nixpkgs.nixlore.dev>
In-Reply-To: <598325@nixpkgs.nixlore.dev>
References: <598325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598325/commits/2f88dcc506f594dc37c096a917f62f9a65262e30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pgsolver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pgsolver/default.nix b/pkgs/development/ocaml-modules/pgsolver/default.nix
index 758ab03ae8db..eeef180a0e26 100644
--- a/pkgs/development/ocaml-modules/pgsolver/default.nix
+++ b/pkgs/development/ocaml-modules/pgsolver/default.nix
@@ -9,13 +9,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "pgsolver";
-  version = "4.4";
+  version = "4.5";
 
   src = fetchFromGitHub {
     owner = "tcsprojects";
     repo = "pgsolver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VQWXvZXfGHCfzz46aARyFXO/xlJ/7s39HFIfisEamXw=";
+    hash = "sha256-S4NKMKisgcdmhS8XeN7TLPPnwB/EPB9YduIt/iUpZEY=";
   };
 
   # upstream missing `public_names` within `executables` stanza
