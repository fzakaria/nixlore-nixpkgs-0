From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eigenwallet: 4.13.3 -> 4.16.1
Date: Sat, 03 Oct 2026 05:22:29 +0000
Message-ID: <569674.patch.3767fd007543@nixpkgs.nixlore.dev>
In-Reply-To: <569674@nixpkgs.nixlore.dev>
References: <569674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569674/commits/3767fd007543cd7e3af69b12910c3034fb6eec9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenwallet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
index 4926053f9018..e2dc3263f46e 100644
--- a/pkgs/by-name/ei/eigenwallet/package.nix
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eigenwallet";
-  version = "4.13.3";
+  version = "4.16.1";
 
   src = fetchurl {
     url = "https://github.com/eigenwallet/core/releases/download/${finalAttrs.version}/eigenwallet_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-nVrl3XY6fN8lA/RUL2P/NzMaOdPUIFxsEYbROk7keTA=";
+    hash = "sha256-Hw7hlu+4S6V/3KD+c9yeV3u4SsEX4haLaBXk7u3uiws=";
   };
 
   nativeBuildInputs = [
