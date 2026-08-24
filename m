From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ares-rs: 0.11.0 -> untagged-6f5c4d8ee9777328c6eb
Date: Mon, 24 Aug 2026 09:54:25 +0000
Message-ID: <556018.patch.5f320a0e80b9@nixpkgs.nixlore.dev>
In-Reply-To: <556018@nixpkgs.nixlore.dev>
References: <556018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556018/commits/5f320a0e80b9793ae9e0665e5d7cc9eaab2efd70
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ares-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/ares-rs/package.nix b/pkgs/by-name/ar/ares-rs/package.nix
index 8eae37d5a066..f9b7980acaba 100644
--- a/pkgs/by-name/ar/ares-rs/package.nix
+++ b/pkgs/by-name/ar/ares-rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ares-rs";
-  version = "0.11.0";
+  version = "untagged-6f5c4d8ee9777328c6eb";
 
   src = fetchFromGitHub {
     owner = "bee-san";
     repo = "ares";
     tag = finalAttrs.version;
-    hash = "sha256-IsIastLIrPknaJcH8sb0plPme+VGvo9DeDIisTD4sRM=";
+    hash = "sha256-TyRp+ffa98LGFOrotld+YA6qJ9ToGlEsvPS82XlNEXI=";
   };
 
-  cargoHash = "sha256-3L1LpmH96rYFB947sEhZcDK5g97zUgr2runjc1EYzZk=";
+  cargoHash = "sha256-R4FuKBegiYu9H4KIQ7nA18E2SL7OE2Io4SYwclhuM9U=";
 
   nativeBuildInputs = [ pkg-config ];
 
