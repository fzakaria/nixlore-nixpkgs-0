From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turso: 0.3.2 -> 0.4.0-pre.18
Date: Wed, 24 Dec 2025 16:35:21 +0000
Message-ID: <473884.patch.10046d00fb91@nixpkgs.nixlore.dev>
In-Reply-To: <473884@nixpkgs.nixlore.dev>
References: <473884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473884/commits/10046d00fb9145b2b4298904830f60c4be68b7bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turso/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/turso/package.nix b/pkgs/by-name/tu/turso/package.nix
index f2315e5499a8..ff96480c42e2 100644
--- a/pkgs/by-name/tu/turso/package.nix
+++ b/pkgs/by-name/tu/turso/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "turso";
-  version = "0.3.2";
+  version = "0.4.0-pre.18";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-biElXD4d6h28Nq7LIjuL+at/y69TxnsJzvnEX8cOM9E=";
+    hash = "sha256-9s2qAzd/kW/4qVSe5awIjNT5sYFC9Zz7kPDVo3crBgM=";
   };
 
-  cargoHash = "sha256-G2VowcxnCRulQ4pJcpfJbH73vkG+KIteeUF1Hq8TEZg=";
+  cargoHash = "sha256-KQxqczRVCGvz89L08mSNeqS9/+xpESU7Zs5UZvQRfPQ=";
 
   cargoBuildFlags = [
     "-p"
