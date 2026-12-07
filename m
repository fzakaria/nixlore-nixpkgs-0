From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kepubify: 5.0.0 -> 5.1.0
Date: Mon, 07 Dec 2026 03:54:20 +0000
Message-ID: <598589.patch.0a6c3fa5ad4c@nixpkgs.nixlore.dev>
In-Reply-To: <598589@nixpkgs.nixlore.dev>
References: <598589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598589/commits/0a6c3fa5ad4cb6f36098dcb5611127071dcdfc07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kepubify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kepubify/package.nix b/pkgs/by-name/ke/kepubify/package.nix
index eb4ee165dd19..1c729c41cf39 100644
--- a/pkgs/by-name/ke/kepubify/package.nix
+++ b/pkgs/by-name/ke/kepubify/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kepubify";
-  version = "5.0.0";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "pgaskin";
     repo = "kepubify";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KotwzKKEgqw+B23g2JOP6CErnuvRvKDn+7/0SpgSS1o=";
+    hash = "sha256-Xqf774GNMi/WkTLUS8mWUP0yuhcAF31+4bknQBVlPfw=";
   };
 
   vendorHash = "sha256-M4mZJmh+qVTJyoHSpNgjBJFwQhQf+w3/hZ8N/Ebe8gU=";
