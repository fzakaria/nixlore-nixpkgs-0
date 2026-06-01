From: "Andrew Gazelka" <andrew@ix.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] journalist: fix malformed vendorHash (stray trailing "s")
Date: Mon, 01 Jun 2026 21:57:30 +0000
Message-ID: <526893.patch.a6fbdf684e77@nixpkgs.nixlore.dev>
In-Reply-To: <526893@nixpkgs.nixlore.dev>
References: <526893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526893/commits/a6fbdf684e77e3c7a3f710bbde22fc0445b31cf5
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/journalist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
index 55dfce15d4dd..4857d336fbfa 100644
--- a/pkgs/by-name/jo/journalist/package.nix
+++ b/pkgs/by-name/jo/journalist/package.nix
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-3MnkndG2c4P3oprIRbzj26oAutEmAgsUx8mjlaDLrkI=";
   };
 
-  vendorHash = "sha256-2EJ96dhhU7FZxMkHOmQo79WCHu8U1AGgFf47FIuQdek=s";
+  vendorHash = "sha256-2EJ96dhhU7FZxMkHOmQo79WCHu8U1AGgFf47FIuQdek=";
 
   ldflags = [
     "-s"
