From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: 2.1.1 -> 2.2.0
Date: Thu, 19 Nov 2026 15:37:25 +0000
Message-ID: <590503.patch.9462c13a889a@nixpkgs.nixlore.dev>
In-Reply-To: <590503@nixpkgs.nixlore.dev>
References: <590503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590503/commits/9462c13a889a5f1147eccf299bda0121e43804ea
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index 90b8dfc7264a..13b7c7f7c2bc 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -11,7 +11,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kache";
-  version = "2.1.1";
+  version = "2.2.0";
   __structuredAttrs = true;
 
   outputs = [ "out" ] ++ lib.optional stdenv.hostPlatform.isUnix "shims";
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "kunobi-ninja";
     repo = "kache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5461iJuvDpibacLGgx7dzA6Dix5UleDnqklgmfQ5p8w=";
+    hash = "sha256-q0B7gnWphc/h4QduBahvZcSL8LfBxNROsoCyp1w+uJY=";
   };
 
-  cargoHash = "sha256-6aGg58ikEDwCZjmtV0H9MySs0UDWMYdHE/qEZO2U0JE=";
+  cargoHash = "sha256-EPtQ79pC5vrCwZPv/30V38v3TaeQ2KGA1kz/Quasu2k=";
 
   nativeBuildInputs = [ pkg-config ];
 
