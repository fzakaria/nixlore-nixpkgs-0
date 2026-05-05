From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/93] alt-ergo: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:51 +0000
Message-ID: <516961.patch.c4f518717382@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/c4f5187173822fe6906903017f207610dbd4e8bf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alt-ergo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alt-ergo/package.nix b/pkgs/by-name/al/alt-ergo/package.nix
index 131ed284957f..a3860af5b97d 100644
--- a/pkgs/by-name/al/alt-ergo/package.nix
+++ b/pkgs/by-name/al/alt-ergo/package.nix
@@ -68,7 +68,7 @@ ocamlPackages.buildDunePackage {
 
   installPhase = ''
     runHook preInstall
-    dune install --prefix $bin ${pname}
+    dune install --prefix $bin alt-ergo
     mkdir -p $out/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib
     mv $bin/lib/alt-ergo $out/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib/
     runHook postInstall
