From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ca-certs-nss: 3.121 -> 3.134
Date: Thu, 26 Nov 2026 11:33:06 +0000
Message-ID: <593582.patch.a1ebccfa9819@nixpkgs.nixlore.dev>
In-Reply-To: <593582@nixpkgs.nixlore.dev>
References: <593582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593582/commits/a1ebccfa98198a453e91ba70a005806efb10cc3f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with env NIXPKGS_ALLOW_INSECURE=1 nix-build -A ocamlPackages.ca-certs-nss
---
 pkgs/development/ocaml-modules/ca-certs-nss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
index 061763973722..546e7f20c264 100644
--- a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
@@ -14,13 +14,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ca-certs-nss";
-  version = "3.121";
+  version = "3.134";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ca-certs-nss/releases/download/v${finalAttrs.version}/ca-certs-nss-${finalAttrs.version}.tbz";
-    hash = "sha256-KLFr7n9DORIkRHXud/xe61DkxKAKPZ1TopGCeK5h45w=";
+    hash = "sha256-lzb/HUvw8LRinwerrDer6pYKbbjZFtR9OIsBHeo3eQY=";
   };
 
   propagatedBuildInputs = [
