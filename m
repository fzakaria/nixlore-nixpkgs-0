From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hath-rust: 1.17.0 -> 1.18.0
Date: Wed, 21 Oct 2026 10:56:13 +0000
Message-ID: <576785.patch.514860a4378c@nixpkgs.nixlore.dev>
In-Reply-To: <576785@nixpkgs.nixlore.dev>
References: <576785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576785/commits/514860a4378c8d101ff7b8d36187f639e2bc8023
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hath-rust/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hath-rust/package.nix b/pkgs/by-name/ha/hath-rust/package.nix
index ba730f19451a..765fb2dc73b2 100644
--- a/pkgs/by-name/ha/hath-rust/package.nix
+++ b/pkgs/by-name/ha/hath-rust/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hath-rust";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "james58899";
     repo = "hath-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X27YlTDviX8F5gZK+CV3DvLKwDCW3MyWeHAWbju2UnE=";
+    hash = "sha256-jU9JEkF4nfk+xXGSHQfGKSYKFJWD5G3qNbcAgydI0fA=";
   };
 
-  cargoHash = "sha256-luXAi6JotliI0bUaXEv6qNv4hgYG/3dM8Jk/42aH7kk=";
+  cargoHash = "sha256-goEeP/a/UfTsb/0yHgOWaY6dAakKMycl4vddYearTeM=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
