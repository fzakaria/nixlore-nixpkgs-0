From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumdl: 0.1.26 -> 0.1.28
Date: Wed, 25 Feb 2026 06:50:39 +0000
Message-ID: <493921.patch.c5de93c0218f@nixpkgs.nixlore.dev>
In-Reply-To: <493921@nixpkgs.nixlore.dev>
References: <493921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493921/commits/c5de93c0218f296de582ef1779dc705abe83c5d0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rvben/rumdl/compare/v0.1.26...v0.1.28

Changelog:

https://github.com/rvben/rumdl/blob/v0.1.27/CHANGELOG.md
https://github.com/rvben/rumdl/blob/v0.1.28/CHANGELOG.md
(cherry picked from commit c7b1d20ad0e6d910e1f22cf4b93eeb2636f99af8)
---
 pkgs/by-name/ru/rumdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 8eb87a23dcc8..26b29c872ec0 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.1.26";
+  version = "0.1.28";
 
   src = fetchFromGitHub {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+GWsVsDhHTWYP3JkNkEfYp9qU53TCKAjkvsZXpGeB8k=";
+    hash = "sha256-cf55SEIeN8aGHfz9mcsqaW+uh9KXId+17v4X4t2KHgU=";
   };
 
-  cargoHash = "sha256-8XsHhXutb+W39OxVgKtFaE+34YTsj+DXNElnFS3DqAU=";
+  cargoHash = "sha256-IE7FDdSIIvYKhXBp6+EaNX3Y8tewU06ufiPUaOU/oIs=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
