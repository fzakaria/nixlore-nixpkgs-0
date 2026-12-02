From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: 11.0-20261127 -> 11.0-20261202
Date: Wed, 02 Dec 2026 22:26:11 +0000
Message-ID: <596834.patch.f04a3e36ff22@nixpkgs.nixlore.dev>
In-Reply-To: <596834@nixpkgs.nixlore.dev>
References: <596834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596834/commits/f04a3e36ff22971abe677679da1f9c3d4361b908
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261202
Diff: https://github.com/nanomatters/proton-salkim/compare/wineland-11.0-20261127...wineland-11.0-20261202
---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index d5838822dde2..3d044239e910 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
-  version = "11.0-20261127";
+  version = "11.0-20261202";
 
   steamDisplayName = "Proton-Wineland";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-oLpz3YhmmZHtEu1QNfBAS87cIqy3/lxJgzUXnXR0R2k=";
+        hash = "sha256-M0up0Ubc2tazuGRKIU9b65H0sRsUYqODvHksu8hYU1s=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64";
