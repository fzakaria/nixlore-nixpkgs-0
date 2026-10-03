From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-nrf: 1.4.5 -> 1.4.6
Date: Sat, 03 Oct 2026 10:02:40 +0000
Message-ID: <569732.patch.cf312f4dab72@nixpkgs.nixlore.dev>
In-Reply-To: <569732@nixpkgs.nixlore.dev>
References: <569732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569732/commits/cf312f4dab7222fbee4c350cb01ba4478626a189
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-nrf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-nrf/package.nix b/pkgs/by-name/fr/free5gc-nrf/package.nix
index 7ff01c236705..4790b6ea33ad 100644
--- a/pkgs/by-name/fr/free5gc-nrf/package.nix
+++ b/pkgs/by-name/fr/free5gc-nrf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-nrf";
-  version = "1.4.5";
+  version = "1.4.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "nrf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qGWyHytZwGxBXNTD+OMNAS+shqz0codvbTU9721M4BI=";
+    hash = "sha256-7yOPsebJRaj40B2YdwMvuDkD7iF40VaoRuqfUnhPaN0=";
   };
 
-  vendorHash = "sha256-JLBt43TmS1GlqHpt0DEOp+pZL8qYyL7ybP24+WhTOY8=";
+  vendorHash = "sha256-8x+O2zWYcrI4uM6h6uoMfH96j2u8+Z9QWhFn+WQLGeI=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
