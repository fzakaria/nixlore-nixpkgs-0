From: "Daniel Toubul" <contact@toubul.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update anytype-heart version to 0.50.3
Date: Wed, 29 Apr 2026 17:01:31 +0000
Message-ID: <514791.patch.e380bf9f4907@nixpkgs.nixlore.dev>
In-Reply-To: <514791@nixpkgs.nixlore.dev>
References: <514791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514791/commits/e380bf9f4907f25349974751b81dc45fac68eabb
X-GitHub-Login: realitymolder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype-heart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 69e632df434c..c13968c9cb4c 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
 
   # Use only versions specified in anytype-ts middleware.version file:
   #  https://github.com/anyproto/anytype-ts/blob/v<anytype-ts-version>/middleware.version
-  version = "0.49.0-rc08";
+  version = "0.50.3";
 
   # Update only together with 'anytype' package.
   # nixpkgs-update: no auto update
