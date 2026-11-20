From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: 0.0.1794124830-gd53e62 -> 0.0.1795176040-g0dd132
Date: Fri, 20 Nov 2026 16:26:27 +0000
Message-ID: <590902.patch.d9e141e2eacd@nixpkgs.nixlore.dev>
In-Reply-To: <590902@nixpkgs.nixlore.dev>
References: <590902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590902/commits/d9e141e2eacd852d4dfacb8ae0608a40b8526be9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 4d171c7414ec..a00071950068 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1794124830-gd53e62";
+  version = "0.0.1795176040-g0dd132";
 
   src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
 
@@ -77,9 +77,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         url = "https://static.ampcode.com/cli/${finalAttrs.version}/amp-${platform}.gz";
         hash =
           {
-            x86_64-linux = "sha256-pxdYN6fCv3GDC/Cf0686d4ZVq5Ns3GuTlITxMszi4NU=";
-            aarch64-linux = "sha256-qEMuj+ns+dPfl1VgLx0cS44VeGa6fLB9j3S/6scb98c=";
-            aarch64-darwin = "sha256-FQHLfb56xD8oJWVgHtkOPXfYUZ4unzcW2D3BcWVpbb8=";
+            x86_64-linux = "sha256-hU6DbBVW8WyFt9+n8pcmahTTe6xGoVbeLUJpZYGIDjU=";
+            aarch64-linux = "sha256-KDVAJAzeMga3pWpyJv9TMyiaA0CVfcjyLbldONIgXOU=";
+            aarch64-darwin = "sha256-bvSDnZiFbzoPTM0H5A7jNfqWrs/JPvMGUHZzRk7GwFE=";
           }
           .${system'};
       }
