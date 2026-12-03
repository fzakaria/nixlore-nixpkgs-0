From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] rns-proxy: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:41 +0000
Message-ID: <597230.patch.1154c2254121@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/1154c22541218fa88baebc9d1db31964eb0d9ce9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rn/rns-proxy/package.nix b/pkgs/by-name/rn/rns-proxy/package.nix
index fd9ac5e4d559..f7c14b29deb4 100644
--- a/pkgs/by-name/rn/rns-proxy/package.nix
+++ b/pkgs/by-name/rn/rns-proxy/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "SOCKS5 tunnels over the Reticulum Network Stack";
     homepage = "https://github.com/mytecor/rns-proxy";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "rns-proxy";
   };
 })
