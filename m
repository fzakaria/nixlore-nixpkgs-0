From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nezha: 2.8.4 -> 2.11.1
Date: Sun, 06 Dec 2026 06:03:05 +0000
Message-ID: <598215.patch.6a56953a0cdb@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/6a56953a0cdbf9087603a97339a970bb51bb1423
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nezha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index c323af319f02..57d9868e6edc 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -49,13 +49,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nezha";
-  version = "2.8.4";
+  version = "2.11.2";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "nezha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DoUjJug+gNZpDSmectMVp0xwkLcs9UcdWqXpQgpcvFE=";
+    hash = "sha256-p4BqEWHqjtFNhMDPu16LPPrGk6FwQUjq9PBuztrenFE=";
   };
 
   proxyVendor = true;
