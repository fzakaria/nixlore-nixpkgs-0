From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] envoy-bin: remove adamcstephens as maintainer
Date: Thu, 04 Sep 2025 13:57:54 +0000
Message-ID: <440175.patch.cabfc7902162@nixpkgs.nixlore.dev>
In-Reply-To: <440175@nixpkgs.nixlore.dev>
References: <440175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440175/commits/cabfc79021627e5533bb7789d2cce29824ed8c0c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, this makes it unowned
---
 pkgs/by-name/en/envoy-bin/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envoy-bin/package.nix b/pkgs/by-name/en/envoy-bin/package.nix
index 335bed3c0acc..d901f837c7eb 100644
--- a/pkgs/by-name/en/envoy-bin/package.nix
+++ b/pkgs/by-name/en/envoy-bin/package.nix
@@ -65,9 +65,7 @@ stdenv.mkDerivation {
     description = "Cloud-native edge and service proxy";
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      adamcstephens
-    ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "envoy";
     platforms = [
       "x86_64-linux"
