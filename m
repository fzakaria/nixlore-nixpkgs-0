From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: 2026.2 -> 2026.3
Date: Tue, 16 Jun 2026 18:49:10 +0000
Message-ID: <532411.patch.8336f9a8653e@nixpkgs.nixlore.dev>
In-Reply-To: <532411@nixpkgs.nixlore.dev>
References: <532411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532411/commits/8336f9a8653ea80666d57ddb8d4617fc1e3a5bb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mullvad/mullvadvpn-app/compare/2026.2...2026.3

Changelog: https://github.com/mullvad/mullvadvpn-app/blob/2026.3/CHANGELOG.md
(cherry picked from commit 8fddae52a8f54f29594a2e68127f81d27d9b3c21)
---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 58dd314a2d96..c37c555b10e0 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -89,14 +89,14 @@ let
   };
 
   hash = selectSystem {
-    x86_64-linux = "sha256-ewJ/XxqwVLF3/MsiN+AZ+jQodMr+JmPtpbcdXe6HNPo=";
-    aarch64-linux = "sha256-hpuLpDA3PMrlOkF172f0PZY+cGe2gBkRTWCwwwYJwQo=";
+    x86_64-linux = "sha256-OMbuc66AhwaIVgkiooUlttDazGLC5BCTiGPXA46TGso=";
+    aarch64-linux = "sha256-pEzb21CSPn/ZflzZGTSJI5Hz3Q+ERFILg8q7V89AN1Q=";
   };
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mullvad-vpn";
-  version = "2026.2";
+  version = "2026.3";
 
   __structuredAttrs = true;
   strictDeps = true;
