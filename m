From: "puttaalu" <ashik@inflo.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-smc-malini: update hash
Date: Mon, 07 Dec 2026 22:03:23 +0000
Message-ID: <598972.patch.af9bfa411162@nixpkgs.nixlore.dev>
In-Reply-To: <598972@nixpkgs.nixlore.dev>
References: <598972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598972/commits/af9bfa411162e197ec50bfdbf8918888dfa569cb
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-malini/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-malini/package.nix b/pkgs/by-name/fo/font-smc-malini/package.nix
index dfba2c6f59cc..70823468bf84 100644
--- a/pkgs/by-name/fo/font-smc-malini/package.nix
+++ b/pkgs/by-name/fo/font-smc-malini/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://smc.org.in/downloads/fonts/malini/Malini.zip";
-    hash = "sha256-2Go6HNy2s2ZcybkuhM62UhwLehnrMMoG89YHDldflZs=";
+    hash = "sha256-0VMT2eG6taucozu4PbHpooGg3m6k8fw9IClTj+t4Z+c=";
     stripRoot = false;
   };
 
