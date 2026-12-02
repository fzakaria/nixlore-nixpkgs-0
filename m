From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261127 -> 11.0-20261202
Date: Wed, 02 Dec 2026 22:26:12 +0000
Message-ID: <596834.patch.7fe7fed69470@nixpkgs.nixlore.dev>
In-Reply-To: <596834@nixpkgs.nixlore.dev>
References: <596834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596834/commits/7fe7fed69470e0c87f487fc59161d3e67c48d11a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261202
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261127...wineland-11.0-20261202
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index 00d29ff26ac5..e6ffbd751d87 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261127";
+  version = "11.0-20261202";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-JWeYFM/r60Y2HRAhdPrcp8mo0F6+TiFF6R/Z45GP/SQ=";
+        hash = "sha256-WvZVyWAzzeQj1Ju9VTibjq6GvkuNhQwGSVKICKeaN9I=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
