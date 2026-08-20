From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everest-bin: 6458 -> stable-1.6458.0
Date: Thu, 20 Aug 2026 00:28:48 +0000
Message-ID: <554535.patch.da7568ffad99@nixpkgs.nixlore.dev>
In-Reply-To: <554535@nixpkgs.nixlore.dev>
References: <554535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554535/commits/da7568ffad999c5e629fc9b60bfbb455b73cc35d
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index 959dcb2be9ce..b7f24988d404 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "everest";
-  version = "6458";
+  version = "stable-1.6458.0";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
