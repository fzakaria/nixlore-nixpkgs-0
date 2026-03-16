From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.frama-c-lannotate: 0.2.4 -> 0.2.5
Date: Mon, 16 Mar 2026 12:40:59 +0000
Message-ID: <500387.patch.0e4fc460cf7a@nixpkgs.nixlore.dev>
In-Reply-To: <500387@nixpkgs.nixlore.dev>
References: <500387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500387/commits/0e4fc460cf7a0369bc8a62220a8db6a82a739196
X-GitHub-Login: redianthus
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
