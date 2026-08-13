From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2patool: 0.27.4 -> 0.27.22
Date: Thu, 13 Aug 2026 10:52:42 +0000
Message-ID: <552244.patch.dc7704e739a1@nixpkgs.nixlore.dev>
In-Reply-To: <552244@nixpkgs.nixlore.dev>
References: <552244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552244/commits/dc7704e739a1a663b4f413618dc7285fa9436315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c2/c2patool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/c2/c2patool/package.nix b/pkgs/by-name/c2/c2patool/package.nix
index f38e364cf02c..e7c2596f7739 100644
--- a/pkgs/by-name/c2/c2patool/package.nix
+++ b/pkgs/by-name/c2/c2patool/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "c2patool";
-  version = "0.27.4";
+  version = "0.27.22";
 
   src = fetchFromGitHub {
     owner = "contentauth";
     repo = "c2pa-rs";
     tag = "c2patool-v${finalAttrs.version}";
-    hash = "sha256-mLF67Kq+lZMaDuBkWW0mD/uKnv0HIrMMrcGEyvUpX1w=";
+    hash = "sha256-YJvQWoCd+eAHy7ZMYUSaHUdOFZ7yg+DIv4ys9Qq2r8w=";
   };
 
-  cargoHash = "sha256-LrzoSShsichdc6RevA087aRo8+OhdCrKz4CPp1jRy5o=";
+  cargoHash = "sha256-CbMOCK9jtaWyLyX9pG2QDECmJC93JxNZmdb3l6H3iko=";
 
   # use the non-vendored openssl
   env.OPENSSL_NO_VENDOR = 1;
