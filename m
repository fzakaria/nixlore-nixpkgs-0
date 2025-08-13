From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 3cpio: remove useFetchCargoVendor
Date: Wed, 13 Aug 2025 11:18:46 +0000
Message-ID: <433355.patch.ea96ba8bf0e4@nixpkgs.nixlore.dev>
In-Reply-To: <433355@nixpkgs.nixlore.dev>
References: <433355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433355/commits/ea96ba8bf0e4e1db18f2518479ddbb7aa8832af5
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3cpio/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/_3/_3cpio/package.nix b/pkgs/by-name/_3/_3cpio/package.nix
index cd9020c80f60..a708c12ff018 100644
--- a/pkgs/by-name/_3/_3cpio/package.nix
+++ b/pkgs/by-name/_3/_3cpio/package.nix
@@ -18,7 +18,6 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-1kdJSwe9v7ojdukj04/G/RDeEk0NVCXmiNoVaelqt4Y=";
   };
 
-  useFetchCargoVendor = true;
   cargoHash = "sha256-axPghG1T5NZYzGRZBwtdBJ5tQh+h8/vep/EmL5ADCjE=";
 
   # Tests attempt to access arbitrary filepaths
