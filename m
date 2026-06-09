From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.hxd: 0.4.0 -> 0.5.0
Date: Tue, 09 Jun 2026 02:27:45 +0000
Message-ID: <529742.patch.4809582d2c20@nixpkgs.nixlore.dev>
In-Reply-To: <529742@nixpkgs.nixlore.dev>
References: <529742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529742/commits/4809582d2c2096b845f5ad087eb56d73a7c933c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/hxd/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
index 9d965c50a226..002977656c68 100644
--- a/pkgs/development/ocaml-modules/hxd/default.nix
+++ b/pkgs/development/ocaml-modules/hxd/default.nix
@@ -10,13 +10,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "hxd";
-  version = "0.4.0";
-
-  minimalOCamlVersion = "4.08";
+  version = "0.5.0";
 
   src = fetchurl {
     url = "https://github.com/dinosaure/hxd/releases/download/v${finalAttrs.version}/hxd-${finalAttrs.version}.tbz";
-    sha256 = "sha256-EAMLciahdQRHGAmtWvwMIAchJkxcbdPVldJIBApxgFg=";
+    hash = "sha256-RTw5TsFWeMXObvEjVuTVgGoCYRdmAPrMp2XexBZx+qk=";
   };
 
   propagatedBuildInputs = lib.optional withLwt lwt;
