From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free5gc-nrf: 1.4.3 -> 1.4.5
Date: Thu, 13 Aug 2026 21:31:17 +0000
Message-ID: <552433.patch.4c80352f66bc@nixpkgs.nixlore.dev>
In-Reply-To: <552433@nixpkgs.nixlore.dev>
References: <552433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552433/commits/4c80352f66bc037ac7faad52064ddced8213061b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-nrf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/free5gc-nrf/package.nix b/pkgs/by-name/fr/free5gc-nrf/package.nix
index 660b90b8410b..7ff01c236705 100644
--- a/pkgs/by-name/fr/free5gc-nrf/package.nix
+++ b/pkgs/by-name/fr/free5gc-nrf/package.nix
@@ -7,17 +7,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "free5gc-nrf";
-  version = "1.4.3";
+  version = "1.4.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "free5gc";
     repo = "nrf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NACwoa5ulIkEPtbHO5sFIyTPu5CDlj+AOCedMgNx3z4=";
+    hash = "sha256-qGWyHytZwGxBXNTD+OMNAS+shqz0codvbTU9721M4BI=";
   };
 
-  vendorHash = "sha256-xfrDXKcAJvYYjplBTXS7SezQX9rLhRomNXilFYVUyLM=";
+  vendorHash = "sha256-JLBt43TmS1GlqHpt0DEOp+pZL8qYyL7ybP24+WhTOY8=";
 
   ldflags = [
     "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
