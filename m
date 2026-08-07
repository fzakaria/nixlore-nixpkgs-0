From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.charon: 2026.08.03 -> 2026.08.06
Date: Fri, 07 Aug 2026 01:48:37 +0000
Message-ID: <550068.patch.da20f38d4dd5@nixpkgs.nixlore.dev>
In-Reply-To: <550068@nixpkgs.nixlore.dev>
References: <550068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550068/commits/da20f38d4dd5a3caabc63df6169b627b3faae8ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/charon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index 7cda2d16bbd4..66c677cb0993 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -16,7 +16,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "charon";
-  version = "2026.08.03";
+  version = "2026.08.06";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
