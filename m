From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stockpile: 0.5.1 -> 0.50
Date: Wed, 25 Nov 2026 17:58:40 +0000
Message-ID: <593195.patch.e5701e82ba8d@nixpkgs.nixlore.dev>
In-Reply-To: <593195@nixpkgs.nixlore.dev>
References: <593195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593195/commits/e5701e82ba8dcbea9ab5ed8b06a7032d89d969cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stockpile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stockpile/package.nix b/pkgs/by-name/st/stockpile/package.nix
index f1a9f9f0b301..7773aab152fd 100644
--- a/pkgs/by-name/st/stockpile/package.nix
+++ b/pkgs/by-name/st/stockpile/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stockpile";
-  version = "0.5.1";
+  version = "0.50";
 
   src = fetchFromCodeberg {
     owner = "turtle";
     repo = "stockpile";
     tag = finalAttrs.version;
-    hash = "sha256-6RYd1vhArdH4s68QOSIDVPQqX2w+Dsa8HLVxCKPzYWo=";
+    hash = "sha256-e8mBZyZFGtiDGsAb4kyNOzLNA9GIE6X8buRJj6DCbxM=";
   };
 
   postPatch = ''
