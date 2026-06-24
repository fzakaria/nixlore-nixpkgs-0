From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asahi-btsync: 0.2.5 -> 0.2.6
Date: Wed, 24 Jun 2026 16:00:25 +0000
Message-ID: <534990.patch.abf782860fd8@nixpkgs.nixlore.dev>
In-Reply-To: <534990@nixpkgs.nixlore.dev>
References: <534990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534990/commits/abf782860fd82a8e4f9093e6dca70a6b2c77eb1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asahi-btsync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/asahi-btsync/package.nix b/pkgs/by-name/as/asahi-btsync/package.nix
index 2c4f9bb415f8..592de4397ad6 100644
--- a/pkgs/by-name/as/asahi-btsync/package.nix
+++ b/pkgs/by-name/as/asahi-btsync/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "asahi-btsync";
-  version = "0.2.5";
+  version = "0.2.6";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-lAfbr2D6dITdlFCbz++OVz2SxYGapiZtrNjeBruBDJ8=";
+    hash = "sha256-hQE93lhD82gJaeVNtGQtIHIbyhrhfTsgY2FjClQ1QbE=";
   };
 
-  cargoHash = "sha256-80B47vRUgb+QWYoxqPWk1gCdWFM5bIxq0tR5FpssRQ4=";
+  cargoHash = "sha256-U1TOJO9LsT0Mu4HEjwFW0CKkuDkM1c4HdtHy0O4PaMM=";
   cargoDepsName = finalAttrs.pname;
 
   nativeBuildInputs = [ pkg-config ];
