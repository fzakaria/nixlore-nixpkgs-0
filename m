From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-wineland-wow64-bin: 11.0-20261117 -> 11.0-20261119
Date: Fri, 20 Nov 2026 22:17:34 +0000
Message-ID: <591035.patch.1fb10433f90f@nixpkgs.nixlore.dev>
In-Reply-To: <591035@nixpkgs.nixlore.dev>
References: <591035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591035/commits/1fb10433f90fa396f3da3f7afecbf0354c3fb5eb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
index cd31979ae04e..2d7c3b83f6e3 100644
--- a/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
+++ b/pkgs/by-name/pr/proton-wineland-wow64-bin/package.nix
@@ -7,7 +7,7 @@
 
 mkProtonBinDerivation (finalAttrs: {
   pname = "proton-wineland-wow64-bin";
-  version = "11.0-20261117";
+  version = "11.0-20261119";
 
   steamDisplayName = "Proton-Wineland-wow64";
 
@@ -15,7 +15,7 @@ mkProtonBinDerivation (finalAttrs: {
     x86_64-linux = {
       src = fetchzip {
         url = "https://github.com/nanomatters/proton-salkim/releases/download/wineland-${finalAttrs.version}/proton-wineland-${finalAttrs.version}-x86_64_wow64.tar.xz";
-        hash = "sha256-lN7FZ00ag/CCJSR4b+06wrmCaz3ezbEZsVNPbWW6aZg=";
+        hash = "sha256-K+cbj/GScTE49PIiI2RpWyUVv4Mk43ZM8nHRiSKB4/w=";
       };
 
       toolName = "proton-wineland-${finalAttrs.version}-x86_64_wow64";
