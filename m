From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/93] ocamlPackages.ca-certs-nss: 3.131.1 -> 3.134
Date: Thu, 26 Nov 2026 10:37:02 +0000
Message-ID: <593545.patch.123f108011d3@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/123f108011d39f913e09c12ed7fec11fe4fe93fc
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ca-certs-nss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
index 16ad34e2abe7..546e7f20c264 100644
--- a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
@@ -14,13 +14,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ca-certs-nss";
-  version = "3.131.1";
+  version = "3.134";
 
   minimalOCamlVersion = "4.13";
 
   src = fetchurl {
     url = "https://github.com/mirage/ca-certs-nss/releases/download/v${finalAttrs.version}/ca-certs-nss-${finalAttrs.version}.tbz";
-    hash = "sha256-hqUGz/mNxj6+xLDuQPYDR/KCnzevVq4k9Jsby4PDoCA=";
+    hash = "sha256-lzb/HUvw8LRinwerrDer6pYKbbjZFtR9OIsBHeo3eQY=";
   };
 
   propagatedBuildInputs = [
