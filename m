From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.visitors: 20251010 -> 20260520
Date: Sat, 11 Oct 2025 00:44:19 +0000
Message-ID: <450854.patch.a5e58928eca5@nixpkgs.nixlore.dev>
In-Reply-To: <450854@nixpkgs.nixlore.dev>
References: <450854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450854/commits/a5e58928eca5dc512d95174e2a4b3158a91c7d45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/visitors/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/visitors/default.nix b/pkgs/development/ocaml-modules/visitors/default.nix
index 840eda455a65..5a63ecc2342c 100644
--- a/pkgs/development/ocaml-modules/visitors/default.nix
+++ b/pkgs/development/ocaml-modules/visitors/default.nix
@@ -5,7 +5,7 @@
   ppxlib,
   ppx_deriving,
   result,
-  version ? if lib.versionAtLeast ppxlib.version "0.36" then "20251010" else "20250212",
+  version ? if lib.versionAtLeast ppxlib.version "0.36" then "20260520" else "20250212",
 }:
 
 buildDunePackage {
@@ -22,7 +22,7 @@ buildDunePackage {
     hash =
       {
         "20250212" = "sha256-AFD4+vriwVGt6lzDyIDuIMadakcgB4j235yty5qqFgQ=";
-        "20251010" = "sha256-3CHXECMHf/UWtLvy7fiOaxx6EizRRtm9HpqRxcRjH3I=";
+        "20260520" = "sha256-QR/kxwojyFOFLeu1JKjBfgmq2xaGZHq8hB1YwVpRVYI=";
       }
       ."${version}";
   };
