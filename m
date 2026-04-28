From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cups: 2.4.16 -> 2.4.19
Date: Tue, 28 Apr 2026 10:25:16 +0000
Message-ID: <514379.patch.fe6b3b95c3e3@nixpkgs.nixlore.dev>
In-Reply-To: <514379@nixpkgs.nixlore.dev>
References: <514379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514379/commits/fe6b3b95c3e35b6abb3c8df2b8c00f7058290a9e
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenPrinting/cups/releases/tag/v2.4.17 (8 CVEs)
https://github.com/OpenPrinting/cups/releases/tag/v2.4.18
https://github.com/OpenPrinting/cups/releases/tag/v2.4.19
---
 pkgs/by-name/cu/cups/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index e57e7f5329f6..dd12a5dcef57 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cups";
-  version = "2.4.16";
+  version = "2.4.19";
 
   src = fetchurl {
     url = "https://github.com/OpenPrinting/cups/releases/download/v${finalAttrs.version}/cups-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-AzlYcgS0+UKN0FkuswHewL+epuqNzl2WkNVr5YWrqS0=";
+    hash = "sha256-ggmEsSpn+YcFeFquLdE0f+CsCXgoAB1Fg/9kV0rtY4k=";
   };
 
   __structuredAttrs = true;
