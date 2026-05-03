From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] ocamlPackages.miou: fix homepage and changelog
Date: Sun, 03 May 2026 09:51:00 +0000
Message-ID: <516067.patch.f3f483d29608@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/f3f483d29608f0828283437b04a404fc23e4338a
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the project moved to GitHub
---
 pkgs/development/ocaml-modules/miou/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/miou/default.nix b/pkgs/development/ocaml-modules/miou/default.nix
index e2ccebb620fe..ecfc7b77a44d 100644
--- a/pkgs/development/ocaml-modules/miou/default.nix
+++ b/pkgs/development/ocaml-modules/miou/default.nix
@@ -20,8 +20,8 @@ buildDunePackage (finalAttrs: {
 
   meta = {
     description = "Composable concurrency primitives for OCaml";
-    homepage = "https://git.robur.coop/robur/miou";
-    changelog = "https://git.robur.coop/robur/miou/src/tag/v${finalAttrs.version}/CHANGES.md";
+    homepage = "https://github.com/robur-coop/miou";
+    changelog = "https://github.com/robur-coop/miou/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
