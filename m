From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvm: fix darwin tests with __darwinAllowLocalNetworking = true;
Date: Sat, 07 Nov 2026 02:48:18 +0000
Message-ID: <584250.patch.82eed85c2bfd@nixpkgs.nixlore.dev>
In-Reply-To: <584250@nixpkgs.nixlore.dev>
References: <584250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584250/commits/82eed85c2bfdf15bdd684d7ac51e85560a8f0443
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zv/zvm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zv/zvm/package.nix b/pkgs/by-name/zv/zvm/package.nix
index d3ac8a5db6df..b6f59e1cffca 100644
--- a/pkgs/by-name/zv/zvm/package.nix
+++ b/pkgs/by-name/zv/zvm/package.nix
@@ -13,6 +13,7 @@ buildGo127Module (finalAttrs: {
   version = "0.9.4";
 
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   outputs = [
     "out"
