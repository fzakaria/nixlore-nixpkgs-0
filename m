From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmsdos: fix version
Date: Wed, 29 Jul 2026 02:26:46 +0000
Message-ID: <546924.patch.69a3135a113b@nixpkgs.nixlore.dev>
In-Reply-To: <546924@nixpkgs.nixlore.dev>
References: <546924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546924/commits/69a3135a113b5082c48e8cbe5b2f240c5f409e1d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmsdos/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmsdos/package.nix b/pkgs/by-name/dm/dmsdos/package.nix
index 0b6fa637d30e..5f18efd0aeff 100644
--- a/pkgs/by-name/dm/dmsdos/package.nix
+++ b/pkgs/by-name/dm/dmsdos/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dmsdos";
-  version = "unstable-2021-02-06";
+  version = "0.9.2.3-unstable-2021-02-06";
 
   src = fetchFromGitHub {
     owner = "sandsmark";
