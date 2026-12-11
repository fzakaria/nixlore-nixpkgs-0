From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woxi: 0.4.0 -> 0.5.0
Date: Fri, 11 Dec 2026 09:48:20 +0000
Message-ID: <600714.patch.d722e0f457f7@nixpkgs.nixlore.dev>
In-Reply-To: <600714@nixpkgs.nixlore.dev>
References: <600714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600714/commits/d722e0f457f7849d8b35bfc4107ae550bbab9eec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woxi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
index 44ab16f5df12..1a54e4c83adf 100644
--- a/pkgs/by-name/wo/woxi/package.nix
+++ b/pkgs/by-name/wo/woxi/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "woxi";
-  version = "0.4.0";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-iXDRJbzA1IQ3EnphipIU8WaTHONkxID+Tuy/NRB2uFQ=";
+    hash = "sha256-ipRqQhoPsTIzSX8ZCkF4+KLRG5ZQp3oD8CiHysqJt8w=";
   };
 
-  cargoHash = "sha256-xAtHqYoPldgQ1JYn3u0TNg6H16uf3QllvE2q8pkDgyU=";
+  cargoHash = "sha256-xgMwbqYTmzUTV1NUxgCiyuvoCgwm7l/u89ym1fRRveg=";
 
   # The test suite compares Woxi's output against the proprietary
   # `wolframscript` engine, which is unavailable in the sandbox.
