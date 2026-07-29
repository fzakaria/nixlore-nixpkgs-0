From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-server: 1.1.14 -> 1.1.16
Date: Wed, 29 Jul 2026 06:18:08 +0000
Message-ID: <546973.patch.2d0e1589d668@nixpkgs.nixlore.dev>
In-Reply-To: <546973@nixpkgs.nixlore.dev>
References: <546973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546973/commits/2d0e1589d6689cde0397eb0e9528f30d6093aeb2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c359c4daf1314378d5d7a017a1552c84415ca00)
---
 pkgs/by-name/ru/rustdesk-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-server/package.nix b/pkgs/by-name/ru/rustdesk-server/package.nix
index 61c4b67912bf..9ce7b5bf7414 100644
--- a/pkgs/by-name/ru/rustdesk-server/package.nix
+++ b/pkgs/by-name/ru/rustdesk-server/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustdesk-server";
-  version = "1.1.14";
+  version = "1.1.16";
 
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk-server";
     tag = finalAttrs.version;
-    hash = "sha256-5LRMey1cxmjLg1s9RtVwgPjHjwYLSQHa6Tyv7r/XEQs=";
+    hash = "sha256-BUXds+MSlOUzH5X0K3RDEoTVU4gmE5vKtQrp/c1gMfQ=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-U1LTnqi2iEsm2U7t0Fr4VJWLo1MdQmeTKrPsNqRWap0=";
+  cargoHash = "sha256-mC4Ca8h87CZOiHdQPb9+Z+GoY3hXILvGcBABT7kgz40=";
 
   nativeBuildInputs = [
     pkg-config
