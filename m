From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbus-xmlgen: 5.4.1 -> 6.0.2
Date: Wed, 21 Oct 2026 13:22:56 +0000
Message-ID: <576830.patch.aa78c2358dbd@nixpkgs.nixlore.dev>
In-Reply-To: <576830@nixpkgs.nixlore.dev>
References: <576830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576830/commits/aa78c2358dbd3d180810d3d69349f0a67c80e406
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zb/zbus-xmlgen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zb/zbus-xmlgen/package.nix b/pkgs/by-name/zb/zbus-xmlgen/package.nix
index 34bd2cb70ca0..b055fdf86dd9 100644
--- a/pkgs/by-name/zb/zbus-xmlgen/package.nix
+++ b/pkgs/by-name/zb/zbus-xmlgen/package.nix
@@ -8,14 +8,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zbus_xmlgen";
-  version = "5.4.1";
+  version = "6.0.2";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-jfK+p5+DoxeGzzti984OZx527xiETtKuWQfLBnXrIAk=";
+    hash = "sha256-lShQi8IGrRRVzYvKKT8hF5HqPnFiYSRN86OA46Q1F1s=";
   };
 
-  cargoHash = "sha256-fnUlEPf/0rd4unjoLRg+HTHwDkC0CkIL+UnRy8/56w0=";
+  cargoHash = "sha256-tG48KabD3d9+NqonWELmtWThKehY6j2nAPBtBws1hjU=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
   nativeCheckInputs = [ rustfmt ];
