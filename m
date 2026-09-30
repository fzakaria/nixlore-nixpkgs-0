From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ocamlPackages.superbol-studio-oss: disable for OCaml < 5.3
Date: Wed, 30 Sep 2026 07:51:30 +0000
Message-ID: <568522.patch.f05ecbad38cc@nixpkgs.nixlore.dev>
In-Reply-To: <568522@nixpkgs.nixlore.dev>
References: <568522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568522/commits/f05ecbad38cc2489496acb05752541a95424d647
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/superbol-studio-oss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
index f4bf444125be..d6b9e52b255f 100644
--- a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
+++ b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
@@ -43,7 +43,7 @@ buildDunePackage (finalAttrs: {
   pname = "superbol-studio-oss";
   version = "1.0.0";
 
-  minimalOCamlVersion = "4.14";
+  minimalOCamlVersion = "5.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
