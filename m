From: "redianthus" <l@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs.framac: add missing camlzip build input
Date: Thu, 04 Dec 2025 15:52:26 +0000
Message-ID: <467858.patch.11d16855088c@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858/commits/11d16855088cb24550e6c3a0feebfff3000cb42c
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framac/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/framac/package.nix b/pkgs/by-name/fr/framac/package.nix
index b3ef7520555c..62d18a181d05 100644
--- a/pkgs/by-name/fr/framac/package.nix
+++ b/pkgs/by-name/fr/framac/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
   ]);
 
   buildInputs = with ocamlPackages; [
+    camlzip
     dune-site
     dune-configurator
     ocamlgraph
