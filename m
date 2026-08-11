From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] proton-vpn/darwin: 6.5.1 -> 6.5.2
Date: Tue, 11 Aug 2026 15:29:17 +0000
Message-ID: <551532.patch.a704af3ba012@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532/commits/a704af3ba01213a6d1ab9c6d0368e9eaaec98453
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/pr/proton-vpn/darwin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
index ed7e2cb3dded..0ff88b543bf1 100644
--- a/pkgs/by-name/pr/proton-vpn/darwin.nix
+++ b/pkgs/by-name/pr/proton-vpn/darwin.nix
@@ -12,11 +12,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-vpn";
-  version = "6.5.1";
+  version = "6.5.2";
 
   src = fetchurl {
     url = "https://protonvpn.com/download/macos/${finalAttrs.version}/ProtonVPN_mac_v${finalAttrs.version}.dmg";
-    hash = "sha256-1QpJ8UxQsO+K1oqJ/JaF1WmbotT5LLTDQxcpG0JUNfg=";
+    hash = "sha256-Zi6pEnZKlfOxAOHCJpWj/CojZt4Q34F2Lzw2pTB+78A=";
   };
 
   __structuredAttrs = true;
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/Applications
-    cp -R ./ProtonVPN/ProtonVPN.app $out/Applications
+    cp -R "./Proton VPN/ProtonVPN.app" $out/Applications
 
     runHook postInstall
   '';
