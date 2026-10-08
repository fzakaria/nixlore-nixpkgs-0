From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] common-proxies: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:06 +0000
Message-ID: <571819.patch.3e53cff3f1a3@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/3e53cff3f1a3579f4c8b54ec6f9d2f42288e3add
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/common-proxies/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/common-proxies/package.nix b/pkgs/by-name/co/common-proxies/package.nix
index 44e2e6f2fe7e..97be373d3f8b 100644
--- a/pkgs/by-name/co/common-proxies/package.nix
+++ b/pkgs/by-name/co/common-proxies/package.nix
@@ -18,7 +18,6 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-qIfca8ebt6+i27X2Gt0m39cmddA5ucbxQmQUyQoItd0=";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   meta = {
     description = "Set of rewrite proxies and gateways for UnifiedPush";
