From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.aeneas: add maintainer evanwporter
Date: Sun, 06 Dec 2026 20:01:55 +0000
Message-ID: <598431.patch.f340badd703d@nixpkgs.nixlore.dev>
In-Reply-To: <598431@nixpkgs.nixlore.dev>
References: <598431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598431/commits/f340badd703df00f21194659983f8a7f0d661590
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/aeneas/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
index 92042fcd11cc..46db2fc7e857 100644
--- a/pkgs/development/ocaml-modules/aeneas/default.nix
+++ b/pkgs/development/ocaml-modules/aeneas/default.nix
@@ -54,7 +54,10 @@ buildDunePackage (finalAttrs: {
     description = "Verification toolchain for Rust programs";
     homepage = "https://github.com/AeneasVerif/aeneas";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      evanwporter
+    ];
     mainProgram = "aeneas";
     platforms = lib.platforms.all;
   };
