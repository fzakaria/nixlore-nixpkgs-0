From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpam: 20230627 -> 20250531
Date: Thu, 06 Aug 2026 12:49:29 +0000
Message-ID: <549866.patch.305465835fef@nixpkgs.nixlore.dev>
In-Reply-To: <549866@nixpkgs.nixlore.dev>
References: <549866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549866/commits/305465835fefa1e3cfcc14557d8221d1b4d372f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openpam/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openpam/package.nix b/pkgs/by-name/op/openpam/package.nix
index 9b7346f79d41..dc041a2f6ca3 100644
--- a/pkgs/by-name/op/openpam/package.nix
+++ b/pkgs/by-name/op/openpam/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openpam";
-  version = "20230627";
+  version = "20250531";
 
   src = fetchurl {
     url = "mirror://sourceforge/openpam/openpam/Ximenia/openpam-${finalAttrs.version}.tar.gz";
-    hash = "sha256-DZrI9bVaYkH1Bz8T7/HpVGFCLEWsGjBEXX4QaOkdtP0=";
+    hash = "sha256-wesvNpiwElgg2Y3b5WmqbUeNeWuLQlkLEa4A8+cgFZU=";
   };
 
   strictDeps = true;
