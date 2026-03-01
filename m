From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fileshelter: 6.3.0 -> 6.4.0
Date: Sun, 01 Mar 2026 20:08:30 +0000
Message-ID: <495601.patch.c043e3b86fe7@nixpkgs.nixlore.dev>
In-Reply-To: <495601@nixpkgs.nixlore.dev>
References: <495601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495601/commits/c043e3b86fe71c9cc30fa049b21a01a63e9d9c0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fileshelter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fileshelter/package.nix b/pkgs/by-name/fi/fileshelter/package.nix
index f14f43ec3f30..0d53700e3704 100644
--- a/pkgs/by-name/fi/fileshelter/package.nix
+++ b/pkgs/by-name/fi/fileshelter/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fileshelter";
-  version = "6.3.0";
+  version = "6.4.0";
 
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "fileshelter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M6Asq3FWK7JpiLwxtNfuzeltO7iWxLOZIYg5lwJCByM=";
+    hash = "sha256-wh2M9bWIgQ3b8q4TVAq88LAomjiwNDND1b2FRsiYZng=";
   };
 
   postPatch = ''
