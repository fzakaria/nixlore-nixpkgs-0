From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: 139.0.17 -> 138.0.48
Date: Sun, 17 Aug 2025 14:35:59 +0000
Message-ID: <434488.patch.4aa221f98ca9@nixpkgs.nixlore.dev>
In-Reply-To: <434488@nixpkgs.nixlore.dev>
References: <434488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434488/commits/4aa221f98ca997c299fa6f8b2495bb00a72bade0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcef/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
index 5fcd3a1ebd63..bb6e111576f1 100644
--- a/pkgs/development/libraries/libcef/default.nix
+++ b/pkgs/development/libraries/libcef/default.nix
@@ -92,14 +92,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcef";
-  version = "139.0.17";
-  gitRevision = "6c347eb";
-  chromiumVersion = "139.0.7258.31";
+  version = "138.0.48";
+  gitRevision = "8bf7dad";
+  chromiumVersion = "138.0.7204.255";
   buildType = "Release";
 
   srcHash = selectSystem {
-    aarch64-linux = "sha256-wTBPGunl1j4PlB5K6jzGtRusLIgOLlKtcQxaZmVr1zc=";
-    x86_64-linux = "sha256-kRMO8DP4El1qytDsAZBdHvR9AAHXce90nPdyfJailBg=";
+    aarch64-linux = "sha256-k7X2xZdiO0YV1/btQVWCumOaE70TDsEKanye2IkNzAA=";
+    x86_64-linux = "sha256-+GsOmYg8m9TLRcfHPqsBNR5qdBomc/2MSXOjzMbIpi0=";
   };
 
   src = fetchurl {
