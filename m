From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestro: 2.12.0 -> 2.12.1
Date: Mon, 02 Nov 2026 19:15:21 +0000
Message-ID: <582362.patch.26a02139e962@nixpkgs.nixlore.dev>
In-Reply-To: <582362@nixpkgs.nixlore.dev>
References: <582362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582362/commits/26a02139e962ef12f918a4a5b9afd3346ef2067a
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maestro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maestro/package.nix b/pkgs/by-name/ma/maestro/package.nix
index d29fa4af2337..d9ca5b0271ec 100644
--- a/pkgs/by-name/ma/maestro/package.nix
+++ b/pkgs/by-name/ma/maestro/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maestro";
-  version = "2.12.0";
+  version = "2.12.1";
 
   src = fetchurl {
     url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${finalAttrs.version}/maestro.zip";
-    hash = "sha256-pgRKhFQvUi9DTF3D1gnmDHRG1CPz7Rsq5RP1xIZj7F4=";
+    hash = "sha256-VNuwcWQlYmYElzy7N0xYXKMCcjddnOFRd6EVJ2Xd2dc=";
   };
 
   dontUnpack = true;
