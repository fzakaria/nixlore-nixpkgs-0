From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mopsa: fix propagated inputs
Date: Thu, 06 Nov 2025 03:52:54 +0000
Message-ID: <459022.patch.7a8399c666d1@nixpkgs.nixlore.dev>
In-Reply-To: <459022@nixpkgs.nixlore.dev>
References: <459022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459022/commits/7a8399c666d1c6cd1347064a2bb69eebb629442e
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c644ee904683c3ef96d56dbc448720e0f876540)
---
 pkgs/development/ocaml-modules/mopsa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mopsa/default.nix b/pkgs/development/ocaml-modules/mopsa/default.nix
index f0f4196d3278..3d581738bcf0 100644
--- a/pkgs/development/ocaml-modules/mopsa/default.nix
+++ b/pkgs/development/ocaml-modules/mopsa/default.nix
@@ -39,14 +39,14 @@ buildDunePackage rec {
   buildInputs = [
     arg-complete
     camlidl
-    flint3
-    libclang
     mpfr
-    pplite
   ];
 
   propagatedBuildInputs = [
     apron
+    flint3
+    libclang
+    pplite
     yojson
     zarith
   ];
