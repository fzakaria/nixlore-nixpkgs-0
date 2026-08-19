From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatsapp-electron: 1.2.9 -> 1.2.10
Date: Wed, 19 Aug 2026 12:24:12 +0000
Message-ID: <554282.patch.e649e6873bb1@nixpkgs.nixlore.dev>
In-Reply-To: <554282@nixpkgs.nixlore.dev>
References: <554282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554282/commits/e649e6873bb1c5b84b2f0578c9a38f43c10460da
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatsapp-electron/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whatsapp-electron/package.nix b/pkgs/by-name/wh/whatsapp-electron/package.nix
index 09227dc1dab3..da83a2083ca9 100644
--- a/pkgs/by-name/wh/whatsapp-electron/package.nix
+++ b/pkgs/by-name/wh/whatsapp-electron/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "whatsapp";
-  version = "1.2.9";
+  version = "1.2.10";
 
   src = fetchFromGitHub {
     owner = "dagmoller";
     repo = "whatsapp-electron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g7EYdPYN1KRS8JQtO0RMkoHyp/2A14YekI1MAzLFoFA=";
+    hash = "sha256-hz3pBudNFJprEZpT53UnsQtWRoiWXco+HnVZtunor2c=";
   };
 
   npmDeps = fetchNpmDeps {
