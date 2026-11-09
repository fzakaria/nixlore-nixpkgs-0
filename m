From: "Th1nkK1D" <witheep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabularis: add sqlite to fix build
Date: Mon, 09 Nov 2026 13:29:19 +0000
Message-ID: <585456.patch.4977bdc92270@nixpkgs.nixlore.dev>
In-Reply-To: <585456@nixpkgs.nixlore.dev>
References: <585456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585456/commits/4977bdc922704568dfcbcca0417dbc09b4229fd1
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabularis/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
index 52451e17b662..5ee66eb2dd50 100644
--- a/pkgs/by-name/ta/tabularis/package.nix
+++ b/pkgs/by-name/ta/tabularis/package.nix
@@ -12,6 +12,7 @@
   webkitgtk_4_1,
   pkg-config,
   openssl,
+  sqlite,
   cacert,
   nix-update-script,
 }:
@@ -60,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
