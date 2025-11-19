From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ppx_lun: unbreak
Date: Wed, 19 Nov 2025 20:20:40 +0000
Message-ID: <463278.patch.cff58264ea8d@nixpkgs.nixlore.dev>
In-Reply-To: <463278@nixpkgs.nixlore.dev>
References: <463278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463278/commits/cff58264ea8d61f4c2c3438fff256fb431246ea8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lun/ppx.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/lun/ppx.nix b/pkgs/development/ocaml-modules/lun/ppx.nix
index c54c07d8a63b..8c701e7042b9 100644
--- a/pkgs/development/ocaml-modules/lun/ppx.nix
+++ b/pkgs/development/ocaml-modules/lun/ppx.nix
@@ -22,6 +22,5 @@ buildDunePackage {
   meta = lun.meta // {
     description = "Optics with lun package and PPX";
     license = lib.licenses.mit;
-    broken = lib.versionAtLeast ppxlib.version "0.36";
   };
 }
