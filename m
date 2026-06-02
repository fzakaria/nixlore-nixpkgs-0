From: "Andrew Gazelka" <andrew@ix.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] journalist: fix malformed vendorHash (stray trailing "s")
Date: Tue, 02 Jun 2026 05:21:31 +0000
Message-ID: <526981.patch.55da7a162f56@nixpkgs.nixlore.dev>
In-Reply-To: <526981@nixpkgs.nixlore.dev>
References: <526981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526981/commits/55da7a162f568a89e5f99c4d6ef4fd0aa00af6b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a6fbdf684e77e3c7a3f710bbde22fc0445b31cf5)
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
