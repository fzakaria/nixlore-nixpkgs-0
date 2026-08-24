From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arwen: 0.0.5-unstable-2026-04-07 -> 0.0.5
Date: Mon, 24 Aug 2026 09:57:32 +0000
Message-ID: <556022.patch.b03fd540c60b@nixpkgs.nixlore.dev>
In-Reply-To: <556022@nixpkgs.nixlore.dev>
References: <556022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556022/commits/b03fd540c60ba9c01757f773390d8f788d12cac7
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arwen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arwen/package.nix b/pkgs/by-name/ar/arwen/package.nix
index 71d35e8a80e3..7d2696625ebe 100644
--- a/pkgs/by-name/ar/arwen/package.nix
+++ b/pkgs/by-name/ar/arwen/package.nix
@@ -6,7 +6,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arwen";
-  version = "0.0.5-unstable-2026-04-07";
+  version = "0.0.5";
 
   src = fetchFromGitHub {
     owner = "nichmor";
