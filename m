From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] viskores: 1.1.1 -> 1.2.0
Date: Thu, 20 Aug 2026 22:19:57 +0000
Message-ID: <554835.patch.eaa0dd0dcf93@nixpkgs.nixlore.dev>
In-Reply-To: <554835@nixpkgs.nixlore.dev>
References: <554835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554835/commits/eaa0dd0dcf93fbc0515fd5aff298188fcd8cf565
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/viskores/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
index 6e48db339efb..5d9663f6c590 100644
--- a/pkgs/by-name/vi/viskores/package.nix
+++ b/pkgs/by-name/vi/viskores/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "viskores";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "viskores";
     repo = "viskores";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fD0L+offvoeYa2yuJ828VRa4GA9/PiyXmxrFAei7u2w=";
+    hash = "sha256-jssanmFezwf8INFlBWSZSyfCYXRpqndbStW804D9t+8=";
   };
 
   nativeBuildInputs = [
