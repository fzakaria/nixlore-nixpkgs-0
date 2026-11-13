From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kache: 2.0.1 -> 2.1.1
Date: Fri, 13 Nov 2026 15:44:04 +0000
Message-ID: <587732.patch.f7f5c53f25d8@nixpkgs.nixlore.dev>
In-Reply-To: <587732@nixpkgs.nixlore.dev>
References: <587732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587732/commits/f7f5c53f25d81ed69d2ce4256d342d8ffa3ff869
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index fda18b1e0981..32be73154a5a 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "2.0.1";
+  version = "2.1.1";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CjU+bbTWRwJDV0aPW5CBrrvRTEFBhFrr/qwm9JptuKk=";
+    hash = "sha256-5461iJuvDpibacLGgx7dzA6Dix5UleDnqklgmfQ5p8w=";
   };
 
-  cargoHash = "sha256-1u++FcH6eQV8TEi6OwgA5VZL/7OKKYfplzoQOQWEVCU=";
+  cargoHash = "sha256-6aGg58ikEDwCZjmtV0H9MySs0UDWMYdHE/qEZO2U0JE=";
 
   nativeBuildInputs = [ pkg-config ];
 
