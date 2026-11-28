From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261124 -> 11.0-20261127
Date: Sat, 28 Nov 2026 14:56:25 +0000
Message-ID: <594596.patch.266ad31db0f3@nixpkgs.nixlore.dev>
In-Reply-To: <594596@nixpkgs.nixlore.dev>
References: <594596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594596/commits/266ad31db0f31e6de1f5f378b7c4fb707e5a3059
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261127
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index bf6c12935d60..00d29ff26ac5 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261124";
+  version = "11.0-20261127";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-N/FA5fy0Bpt+DYpcUzK2hYK7FlyrbDqxEtWuFqOJMM4=";
+        hash = "sha256-JWeYFM/r60Y2HRAhdPrcp8mo0F6+TiFF6R/Z45GP/SQ=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
