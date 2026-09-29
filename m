From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocsipersist-lib: 2.1.0 -> 3.1.2
Date: Tue, 29 Sep 2026 00:57:44 +0000
Message-ID: <568068.patch.6ca77fff7100@nixpkgs.nixlore.dev>
In-Reply-To: <568068@nixpkgs.nixlore.dev>
References: <568068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568068/commits/6ca77fff710075e06a2992f4f01b72446fb5d777
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocsipersist/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocsipersist/lib.nix b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
index d498b0e41eb2..cdad289f461c 100644
--- a/pkgs/development/ocaml-modules/ocsipersist/lib.nix
+++ b/pkgs/development/ocaml-modules/ocsipersist/lib.nix
@@ -9,7 +9,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ocsipersist-lib";
-  version = "2.1.0";
+  version = "3.1.2";
 
   minimalOCamlVersion = "4.13";
 
@@ -17,7 +17,7 @@ buildDunePackage (finalAttrs: {
     owner = "ocsigen";
     repo = "ocsipersist";
     tag = finalAttrs.version;
-    hash = "sha256-YJzfgeyNXgBXAK607ROUXUmSpMKYx63ofZaBB8dnsq4=";
+    hash = "sha256-/d1xl1Di12TFTU7mvIVfqZk8k9X77amp1vU5K8aM47s=";
   };
 
   buildInputs = [ lwt_ppx ];
