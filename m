From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ts-warp: 1.5.11 -> 1.5.12
Date: Mon, 07 Sep 2026 15:46:18 +0000
Message-ID: <560921.patch.333ae3686e3a@nixpkgs.nixlore.dev>
In-Reply-To: <560921@nixpkgs.nixlore.dev>
References: <560921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560921/commits/333ae3686e3a8f34f820269b1618a1c4c25d3fca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/ts-warp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/ts-warp/package.nix b/pkgs/by-name/ts/ts-warp/package.nix
index 591cad814f36..fd6a3cdfc338 100644
--- a/pkgs/by-name/ts/ts-warp/package.nix
+++ b/pkgs/by-name/ts/ts-warp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ts-warp";
-  version = "1.5.11";
+  version = "1.5.12";
 
   src = fetchFromGitHub {
     owner = "mezantrop";
     repo = "ts-warp";
     tag = finalAttrs.version;
-    hash = "sha256-izSQ7VsI+zuX9t2GMjyb5JaXnfkXIGPSf1QUHwaiHvY=";
+    hash = "sha256-TGp5wdO1grsMkGMKWPNJJee/b3CkhiQrxhQ0Aa5u4GU=";
   };
 
   nativeBuildInputs = [ which ];
