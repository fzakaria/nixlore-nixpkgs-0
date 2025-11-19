From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metacubexd: 1.192.0 -> 1.202.0
Date: Wed, 19 Nov 2025 19:05:29 +0000
Message-ID: <463262.patch.bf3db9311bf8@nixpkgs.nixlore.dev>
In-Reply-To: <463262@nixpkgs.nixlore.dev>
References: <463262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463262/commits/bf3db9311bf83de57983ec7c6a2a9ac48b4c4e44
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metacubexd/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/me/metacubexd/package.nix b/pkgs/by-name/me/metacubexd/package.nix
index 7c04d30ffe5f..38d7a4444ea8 100644
--- a/pkgs/by-name/me/metacubexd/package.nix
+++ b/pkgs/by-name/me/metacubexd/package.nix
@@ -3,29 +3,29 @@
   fetchFromGitHub,
   nix-update-script,
   nodejs,
-  pnpm_9,
+  pnpm_10,
   stdenv,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "metacubexd";
-  version = "1.192.0";
+  version = "1.202.0";
 
   src = fetchFromGitHub {
     owner = "MetaCubeX";
     repo = "metacubexd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OZLwKckwiw0FPJYOLgj9bXEm6xq9SmDrDZNQhM0r7dc=";
+    hash = "sha256-2fvXRjQxQr+xdhnRBBij9tQNXZk/WVow1+EAkuSM1uY=";
   };
 
   nativeBuildInputs = [
-    pnpm_9.configHook
+    pnpm_10.configHook
     nodejs
   ];
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 1;
-    hash = "sha256-v+wuYGK0WEgrPNBLuLnoO/uDEk6AqJTlNJZHTpEb4mc=";
+    hash = "sha256-AfhYvxeSQfBIvdccj1YKczRoVs+IU689i8UKLBv6cys=";
   };
 
   buildPhase = ''
