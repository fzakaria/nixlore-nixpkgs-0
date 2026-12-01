From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestro: 2.12.1 -> 2.13.0
Date: Tue, 01 Dec 2026 04:21:16 +0000
Message-ID: <595937.patch.8a3bd9b02a2e@nixpkgs.nixlore.dev>
In-Reply-To: <595937@nixpkgs.nixlore.dev>
References: <595937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595937/commits/8a3bd9b02a2e8bc6a945ef4a7406255bfb332eb1
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maestro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maestro/package.nix b/pkgs/by-name/ma/maestro/package.nix
index d9ca5b0271ec..c74f8c5d393e 100644
--- a/pkgs/by-name/ma/maestro/package.nix
+++ b/pkgs/by-name/ma/maestro/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maestro";
-  version = "2.12.1";
+  version = "2.13.0";
 
   src = fetchurl {
     url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${finalAttrs.version}/maestro.zip";
-    hash = "sha256-VNuwcWQlYmYElzy7N0xYXKMCcjddnOFRd6EVJ2Xd2dc=";
+    hash = "sha256-zMU2Z57TXjqEt+nlw2TyNxIEwpH7Mx/sjADj5Jbdpf8=";
   };
 
   dontUnpack = true;
