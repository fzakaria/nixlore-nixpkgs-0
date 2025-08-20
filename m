From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaperglot-cli: 0-unstable-2025-08-11 -> 0-unstable-2025-08-15
Date: Wed, 20 Aug 2025 11:14:00 +0000
Message-ID: <435231.patch.818946d2d539@nixpkgs.nixlore.dev>
In-Reply-To: <435231@nixpkgs.nixlore.dev>
References: <435231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435231/commits/818946d2d5392a513612bc545533c2838e616b3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaperglot-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shaperglot-cli/package.nix b/pkgs/by-name/sh/shaperglot-cli/package.nix
index a7bf716f8e93..9c5b8b709147 100644
--- a/pkgs/by-name/sh/shaperglot-cli/package.nix
+++ b/pkgs/by-name/sh/shaperglot-cli/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "shaperglot-cli";
-  version = "0-unstable-2025-08-11";
+  version = "0-unstable-2025-08-15";
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "shaperglot";
-    rev = "b7ba56e583e89a1c169f4ef7c3419e4e76e00974";
-    hash = "sha256-XFzsUzHa4KsyDWlOKlWHBNimn1hzdrtCPe+lFrs0EDc=";
+    rev = "814324e00bf732f2d73ff205680b1cc2bb3a87c5";
+    hash = "sha256-UF7c4ZS603uarghmD3XCc6QKo1HBLR0kmyhLn/pSYKM=";
   };
 
-  cargoHash = "sha256-Md48ovCG8pEPbTz6R0nks6rZxO3UEdZ/SYRVgffCIKU=";
+  cargoHash = "sha256-rGQhJm5HvUUJaSy2z3FnWblHFeJMoyTLmsH+ZKYDkCQ=";
 
   cargoBuildFlags = [
     "--package=shaperglot-cli"
