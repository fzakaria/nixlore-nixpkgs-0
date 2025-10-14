From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/43] ocamlPackages.bistro: fix meta.broken
Date: Tue, 14 Oct 2025 04:44:27 +0000
Message-ID: <451864.patch.904eda08ed23@nixpkgs.nixlore.dev>
In-Reply-To: <451864@nixpkgs.nixlore.dev>
References: <451864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451864/commits/904eda08ed23151982e9cec29b0bd5255a967ed9
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bistro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
index a861414c4a27..e717ae737d51 100644
--- a/pkgs/development/ocaml-modules/bistro/default.nix
+++ b/pkgs/development/ocaml-modules/bistro/default.nix
@@ -48,6 +48,6 @@ buildDunePackage rec {
     description = "Build and execute typed scientific workflows";
     maintainers = [ lib.maintainers.vbgl ];
     license = lib.licenses.gpl2;
-    meta.broken = lib.versionAtLeast ppxlib.version "0.36";
+    broken = lib.versionAtLeast ppxlib.version "0.36";
   };
 }
