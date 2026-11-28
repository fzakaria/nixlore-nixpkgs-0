From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261124 -> 11.0-20261127
Date: Sat, 28 Nov 2026 14:56:26 +0000
Message-ID: <594596.patch.98b4657fb24d@nixpkgs.nixlore.dev>
In-Reply-To: <594596@nixpkgs.nixlore.dev>
References: <594596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594596/commits/98b4657fb24d4c2304fe04df5b3bdd17ba58fad9
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261127
---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index d7cc0a7822d6..1589505a91bb 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261124";
+  version = "11.0-20261127";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-wVHuWGwwpbSIyKxKuZj2CrRwAdJsIMHymPQEYWh7aTs=";
+        hash = "sha256-CEdKVMDLRp2nBUaMcu6imE8jqT9f4zGsQp6uG1hUufA=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
