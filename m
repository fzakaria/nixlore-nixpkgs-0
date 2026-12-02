From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261127 -> 11.0-20261202
Date: Wed, 02 Dec 2026 22:26:13 +0000
Message-ID: <596834.patch.42cd2855c6e9@nixpkgs.nixlore.dev>
In-Reply-To: <596834@nixpkgs.nixlore.dev>
References: <596834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596834/commits/42cd2855c6e95676bef7ee629a4ea7fc134b138d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261202
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261127...wineland-11.0-20261202
---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index 1589505a91bb..a6c0bade33a7 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261127";
+  version = "11.0-20261202";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-CEdKVMDLRp2nBUaMcu6imE8jqT9f4zGsQp6uG1hUufA=";
+        hash = "sha256-60Y5A3cx0pAjq+XGvklw9GM2WFM8FU2HPvrwUCc/utM=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
