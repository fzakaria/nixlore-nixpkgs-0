From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cat9: 0-unstable-2025-12-26 -> sub
Date: Mon, 24 Aug 2026 20:47:37 +0000
Message-ID: <556206.patch.5f8b3c8ad99c@nixpkgs.nixlore.dev>
In-Reply-To: <556206@nixpkgs.nixlore.dev>
References: <556206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556206/commits/5f8b3c8ad99cd0d3808cd329f4e89bea37f639a6
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cat9/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cat9/package.nix b/pkgs/by-name/ca/cat9/package.nix
index 58c97ca231fd..d5aaae9f39cd 100644
--- a/pkgs/by-name/ca/cat9/package.nix
+++ b/pkgs/by-name/ca/cat9/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cat9";
-  version = "0-unstable-2025-12-26";
+  version = "sub";
 
   src = fetchFromCodeberg {
     owner = "letoram";
