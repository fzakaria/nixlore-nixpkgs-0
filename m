From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: 0.0.1793104576-gc52692 -> 0.0.1794124830-gd53e62
Date: Sun, 08 Nov 2026 09:23:05 +0000
Message-ID: <584877.patch.153bed185925@nixpkgs.nixlore.dev>
In-Reply-To: <584877@nixpkgs.nixlore.dev>
References: <584877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584877/commits/153bed185925f5b47d4df50738ba3645cb51fdd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 684839b30ad8..4d171c7414ec 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1793104576-gc52692";
+  version = "0.0.1794124830-gd53e62";
 
   src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
 
@@ -77,9 +77,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         url = "https://static.ampcode.com/cli/${finalAttrs.version}/amp-${platform}.gz";
         hash =
           {
-            x86_64-linux = "sha256-t+xts5vcxBu27TgUNdahdgAMeiCpqswGu957Iet7ODo=";
-            aarch64-linux = "sha256-jGccndN4DuRFS4caI/RfuH1gk4csUiwJ5WcYDmWSUFY=";
-            aarch64-darwin = "sha256-581jSONp1MnH4lWzwWgj/6PivwKvFuRUVrjcoTvszfI=";
+            x86_64-linux = "sha256-pxdYN6fCv3GDC/Cf0686d4ZVq5Ns3GuTlITxMszi4NU=";
+            aarch64-linux = "sha256-qEMuj+ns+dPfl1VgLx0cS44VeGa6fLB9j3S/6scb98c=";
+            aarch64-darwin = "sha256-FQHLfb56xD8oJWVgHtkOPXfYUZ4unzcW2D3BcWVpbb8=";
           }
           .${system'};
       }
