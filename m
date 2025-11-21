From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso: 0.3.2 -> 0.4.0-pre.2
Date: Fri, 21 Nov 2025 23:27:35 +0000
Message-ID: <463876.patch.8900db565bd4@nixpkgs.nixlore.dev>
In-Reply-To: <463876@nixpkgs.nixlore.dev>
References: <463876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463876/commits/8900db565bd4395c7bad3e0ad992aaee0fcc9eee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
index f2315e5499a8..57608c75e9f9 100644
--- a/pkgs/by-name/tu/turso/package.nix
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turso";
-  version = "0.3.2";
+  version = "0.4.0-pre.2";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-biElXD4d6h28Nq7LIjuL+at/y69TxnsJzvnEX8cOM9E=";
+    hash = "sha256-DVLiENbyBZjV5lModxj15WenlEINlkI/0eGFHjUG5zc=";
   };
 
-  cargoHash = "sha256-G2VowcxnCRulQ4pJcpfJbH73vkG+KIteeUF1Hq8TEZg=";
+  cargoHash = "sha256-GYYWC3hz9Lx/PhBJXwFcA1Ax6fngiDOeCjuAjbRLKUs=";
 
   cargoBuildFlags = [
     "-p"
