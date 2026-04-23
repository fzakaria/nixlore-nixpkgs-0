From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.frama-c-lannotate: 0.2.4 -> 0.2.5
Date: Thu, 23 Apr 2026 21:46:26 +0000
Message-ID: <512924.patch.b88623e40b0f@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924/commits/b88623e40b0f9deed0198360275b158f166f7da0
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/frama-c-lannotate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix b/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
index 2c3ddf58b9c5..c6401c1d1a1d 100644
--- a/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
+++ b/pkgs/development/ocaml-modules/frama-c-lannotate/default.nix
@@ -8,11 +8,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "frama-c-lannotate";
-  version = "0.2.4";
+  version = "0.2.5";
 
   src = fetchzip {
     url = "https://git.frama-c.com/pub/ltest/lannotate/-/archive/${finalAttrs.version}/lannotate-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-JoD2M3R3/DcUMt33QOvwqHg4eToCgjB8riKc09TWdyc=";
+    hash = "sha256-S7/So+1HBdkeq4k7BisEe2gpzW4vHFi6x8J8evaPgRw=";
   };
 
   propagatedBuildInputs = [
