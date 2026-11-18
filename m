From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261114 -> 11.0-20261117
Date: Wed, 18 Nov 2026 04:04:08 +0000
Message-ID: <589742.patch.de0dad8fec2c@nixpkgs.nixlore.dev>
In-Reply-To: <589742@nixpkgs.nixlore.dev>
References: <589742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589742/commits/de0dad8fec2c1e0550f960720610e8ce2eef704c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nanomatters/proton-salkim/releases/tag/wineland-11.0-20261117
---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index 3afe072c03ef..71193fa6f757 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261114";
+  version = "11.0-20261117";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-Z53UQjQBDQy0h5MCGD5YczBN9axlUR0TWm/bavnHx0o=";
+        hash = "sha256-FnwUR7BLwFgrt4fFNj69Ti45G5FW66ryvfcKe3Byfqo=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
