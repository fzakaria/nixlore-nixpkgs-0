From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] gogcli: 0.48.2 -> 0.48.3
Date: Thu, 05 Feb 2026 16:51:57 +0000
Message-ID: <487343.patch.edf20e8bfb0c@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/edf20e8bfb0c3835635d973a0dcb572eb545f48d
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index fa44aa8fe5f4..88e720d0b20f 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gogcli";
-  version = "0.48.2";
+  version = "0.48.3";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M6Dt5IzpWPbjrJ0Iryeub0l5uCMCxzeyiw1u0drKOK8=";
+    hash = "sha256-nxEKqIr4bjzxsM7xMl6wdvgl5TONPkVy+KS2/zh8w+0=";
   };
 
-  vendorHash = "sha256-ZDKRGXRFfjMp1z/aV4gBjmHY8AjCfFU3Ath8t4bwjNA=";
+  vendorHash = "sha256-lEBAVLdjfEqE9s/E2rVxtnFaptO7+wwiPHxhR8ltO+8=";
 
   subPackages = [ "cmd/gog" ];
 
