From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] namespace-cli: 0.0.595 -> 0.0.600
Date: Mon, 23 Nov 2026 15:11:27 +0000
Message-ID: <592154.patch.e23e9c5dfd76@nixpkgs.nixlore.dev>
In-Reply-To: <592154@nixpkgs.nixlore.dev>
References: <592154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592154/commits/e23e9c5dfd769caad8cf7d7938fab25b2240e73c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/namespace-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/namespace-cli/package.nix b/pkgs/by-name/na/namespace-cli/package.nix
index 37ac9d58f69f..b5cdfed10c38 100644
--- a/pkgs/by-name/na/namespace-cli/package.nix
+++ b/pkgs/by-name/na/namespace-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "namespace-cli";
-  version = "0.0.595";
+  version = "0.0.600";
 
   src = fetchFromGitHub {
     owner = "namespacelabs";
     repo = "foundation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kWlLO6IaM+QUcmXp4VO0pb41eiMmrkaEShoriCddQKY=";
+    hash = "sha256-8eaE051rqPNydnPnU9WqFmJG20pZ5o2v85MiNGkdTqw=";
   };
 
-  vendorHash = "sha256-GDQtz2x5mQpsPbAPmFz4LXWhcrNjTeF85I7v+jDxpTY=";
+  vendorHash = "sha256-yB+xEBQomgE89SGzqQ/YmPnoM1wKJG6r+ieYM+8tdqk=";
 
   subPackages = [
     "cmd/nsc"
