From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cliproxyapi: 8.1.8 -> 8.1.12
Date: Thu, 03 Dec 2026 05:33:50 +0000
Message-ID: <596918.patch.54648c28d730@nixpkgs.nixlore.dev>
In-Reply-To: <596918@nixpkgs.nixlore.dev>
References: <596918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596918/commits/54648c28d7303c017dc17e425698a9eef22932ca
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ac1f14b5a09b38f825296d06390d46dbecf9b0b)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 35553c749bff..88ac401a3231 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.8";
+  version = "8.1.12";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jkx9qG5M7i3lIfde+vnTmC89IHq4bE28pK5xJohdE2Q=";
+    hash = "sha256-636vusxtFtxwPewAw9TLl3LMW1CZDY/eFCxhNeWsYTI=";
   };
 
   vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
