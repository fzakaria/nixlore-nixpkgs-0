From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] proton-wineland-bin: 11.0-20261117 -> 11.0.20261119
Date: Fri, 20 Nov 2026 22:17:32 +0000
Message-ID: <591035.patch.9938f52d01a9@nixpkgs.nixlore.dev>
In-Reply-To: <591035@nixpkgs.nixlore.dev>
References: <591035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591035/commits/9938f52d01a93479994b5291db091f6073d7a5ea
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-bin/package.nix b/pkgs/by-name/pr/proton-wineland-bin/package.nix
index 78d522302c53..d50fa007c615 100644
--- a/pkgs/by-name/pr/proton-wineland-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-bin";
-  version = "11.0-20261117";
+  version = "11.0-20261119";
 
   steamDisplayName = "Proton-Wineland";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64.tar.xz";
-        hash = "sha256-g1kdlrbxQLZDqLeQh4uvhhAjHECIWLUqEpp61q2dGB4=";
+        hash = "sha256-Mt1wrZR8K6SvZulk3Axw9SPRiCCbiDYvEweCI5fDkPw=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64";
