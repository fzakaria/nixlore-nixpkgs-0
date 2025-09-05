From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxx: 0-unstable-2025-08-18 -> 0.1.2
Date: Fri, 05 Sep 2025 14:54:50 +0000
Message-ID: <440446.patch.50c6f2f2f703@nixpkgs.nixlore.dev>
In-Reply-To: <440446@nixpkgs.nixlore.dev>
References: <440446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440446/commits/50c6f2f2f703cacf5a3244643b8d8dfc4f5f7e4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
index d9d25fa6824f..40516b21a49a 100644
--- a/pkgs/by-name/do/doxx/package.nix
+++ b/pkgs/by-name/do/doxx/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "doxx";
-  version = "0-unstable-2025-08-18";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "bgreenwell";
