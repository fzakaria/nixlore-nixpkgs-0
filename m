From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliproxyapi: 8.1.12 -> 8.1.18
Date: Thu, 10 Dec 2026 06:02:10 +0000
Message-ID: <600176.patch.e674839c453e@nixpkgs.nixlore.dev>
In-Reply-To: <600176@nixpkgs.nixlore.dev>
References: <600176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600176/commits/e674839c453ed750eae99ec33478a34da4f4d77b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 52417052e8f23ab7816b04d1a56a180fe53ea6ad)
---
 pkgs/by-name/cl/cliproxyapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 88ac401a3231..24c3fecf8caf 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -11,13 +11,13 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "cliproxyapi";
-  version = "8.1.12";
+  version = "8.1.18";
 
   src = fetchFromGitHub {
     owner = "router-for-me";
     repo = "CLIProxyAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-636vusxtFtxwPewAw9TLl3LMW1CZDY/eFCxhNeWsYTI=";
+    hash = "sha256-tJIN9I/qp3fmArPXpUT+ByvM1dP4X5kVJZ88310rrE0=";
   };
 
   vendorHash = "sha256-WUbMD30d1CU1KWFey8dIG0K/lO4TCObiuDJowITRwk8=";
