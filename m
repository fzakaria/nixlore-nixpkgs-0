From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proton-wineland-v3-bin: 11.0-20261117 -> 11.0-20261119
Date: Fri, 20 Nov 2026 22:17:33 +0000
Message-ID: <591035.patch.0b41dadf954b@nixpkgs.nixlore.dev>
In-Reply-To: <591035@nixpkgs.nixlore.dev>
References: <591035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591035/commits/0b41dadf954bc6d796c085152acf679a8d9e8732
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-v3-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
index 71193fa6f757..bcb472ce52b2 100644
--- a/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-v3-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-v3-bin";
-  version = "11.0-20261117";
+  version = "11.0-20261119";
 
   steamDisplayName = "Proton-Wineland-v3";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_v3.tar.xz";
-        hash = "sha256-FnwUR7BLwFgrt4fFNj69Ti45G5FW66ryvfcKe3Byfqo=";
+        hash = "sha256-S2TQATsTMY9W5/Gmhgr9SAPTXrtOHmDpnf/ZpNSW/4I=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_v3";
