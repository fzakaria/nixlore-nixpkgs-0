From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugs: 2.1.24 -> 2.1.27
Date: Mon, 10 Aug 2026 09:01:31 +0000
Message-ID: <551059.patch.c5a083a3624e@nixpkgs.nixlore.dev>
In-Reply-To: <551059@nixpkgs.nixlore.dev>
References: <551059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551059/commits/c5a083a3624ed03c22ca30f1ec9e214a48e6c850
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ug/ugs/package.nix b/pkgs/by-name/ug/ugs/package.nix
index 8c2fe4755888..74e971bc3953 100644
--- a/pkgs/by-name/ug/ugs/package.nix
+++ b/pkgs/by-name/ug/ugs/package.nix
@@ -19,11 +19,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ugs";
-  version = "2.1.24";
+  version = "2.1.27";
 
   src = fetchzip {
     url = "https://github.com/winder/Universal-G-Code-Sender/releases/download/v${finalAttrs.version}/UniversalGcodeSender.zip";
-    hash = "sha256-YDoH2romuozMWDBhZu5vW+XHHzqLJi3qYedQX2gzsGM=";
+    hash = "sha256-uIQQ+KtsrTGzmJAbNtuyRah/Oo7+lO9pHh6zIn98hcA=";
   };
 
   dontUnpack = true;
