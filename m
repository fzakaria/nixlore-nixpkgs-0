From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] wrangler: 4.59.3 -> 4.60.0
Date: Thu, 29 Jan 2026 04:27:58 +0000
Message-ID: <484964.patch.8460706630f3@nixpkgs.nixlore.dev>
In-Reply-To: <484964@nixpkgs.nixlore.dev>
References: <484964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484964/commits/8460706630f3d625ab7819fc839682b357c8cbf5
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0763177a65b271e4f5c131b1be0d9ba62fe3e4a1)
---
 pkgs/by-name/wr/wrangler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 04a2486fbbdf..58f411b73d65 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -19,13 +19,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wrangler";
-  version = "4.59.3";
+  version = "4.60.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "workers-sdk";
     rev = "wrangler@${finalAttrs.version}";
-    hash = "sha256-DKKngT58p8x+Qzl550468JDOQuymQmzPwkLL/iB7Aa4=";
+    hash = "sha256-lRdQrUgEr7KS/05BXZW7h3JS91d3gM8w+RLlaLC98RU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
