From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/39] rust-motd: prepare for structuredAttrs by moving OPENSSL_NO_VENDOR into env
Date: Fri, 19 Dec 2025 22:21:18 +0000
Message-ID: <472529.patch.3d11e977b094@nixpkgs.nixlore.dev>
In-Reply-To: <472529@nixpkgs.nixlore.dev>
References: <472529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472529/commits/3d11e977b094e3cd4852c427d673b2ebc1a10ecd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-motd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-motd/package.nix b/pkgs/by-name/ru/rust-motd/package.nix
index fa9700e11cde..61eebe84f288 100644
--- a/pkgs/by-name/ru/rust-motd/package.nix
+++ b/pkgs/by-name/ru/rust-motd/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-  OPENSSL_NO_VENDOR = 1;
+  env.OPENSSL_NO_VENDOR = 1;
 
   meta = {
     description = "Beautiful, useful MOTD generation with zero runtime dependencies";
