From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skytemple-rust: Fix license metadata
Date: Thu, 24 Sep 2026 16:17:05 +0000
Message-ID: <566565.patch.01f81a6f74b7@nixpkgs.nixlore.dev>
In-Reply-To: <566565@nixpkgs.nixlore.dev>
References: <566565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566565/commits/01f81a6f74b712a91c3e58d162629bf25e925a99
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skytemple-rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/skytemple-rust/default.nix b/pkgs/development/python-modules/skytemple-rust/default.nix
index c4026e949f5d..808896fb90d5 100644
--- a/pkgs/development/python-modules/skytemple-rust/default.nix
+++ b/pkgs/development/python-modules/skytemple-rust/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Binary Rust extensions for SkyTemple";
     homepage = "https://github.com/SkyTemple/skytemple-rust";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ marius851000 ];
   };
 })
