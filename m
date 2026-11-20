From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woxi: 0.3.0 -> 0.4.0
Date: Fri, 20 Nov 2026 10:33:48 +0000
Message-ID: <590803.patch.6b262cc20b76@nixpkgs.nixlore.dev>
In-Reply-To: <590803@nixpkgs.nixlore.dev>
References: <590803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590803/commits/6b262cc20b76f8e0bd4a35d885087f03ba22b618
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woxi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
index 85d36d24a89f..44ab16f5df12 100644
--- a/pkgs/by-name/wo/woxi/package.nix
+++ b/pkgs/by-name/wo/woxi/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "woxi";
-  version = "0.3.0";
+  version = "0.4.0";
 
   __structuredAttrs = true;
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-gw2pudFKAFJ6MXzpqg7p5pHPhmQMTPH6hjlEPK6wr60=";
+    hash = "sha256-iXDRJbzA1IQ3EnphipIU8WaTHONkxID+Tuy/NRB2uFQ=";
   };
 
-  cargoHash = "sha256-mNA54ukwF6vsbm3sZnlfTENU/Hl2JAXfcZyDfj7LjY4=";
+  cargoHash = "sha256-xAtHqYoPldgQ1JYn3u0TNg6H16uf3QllvE2q8pkDgyU=";
 
   # The test suite compares Woxi's output against the proprietary
   # `wolframscript` engine, which is unavailable in the sandbox.
