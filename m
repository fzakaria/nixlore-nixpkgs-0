From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: 25.07-unstable-2026-03-01 -> 0-unstable-2026-03-19
Date: Mon, 23 Mar 2026 07:18:43 +0000
Message-ID: <502452.patch.1e2a6790ba32@nixpkgs.nixlore.dev>
In-Reply-To: <502452@nixpkgs.nixlore.dev>
References: <502452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502452/commits/1e2a6790ba32e20ec8a7a5ad26327c195f27a11c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 644e4c2da6fb..5ffda38f0e79 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "steelix";
-  version = "25.07-unstable-2026-03-01";
+  version = "0-unstable-2026-03-19";
 
   src = fetchFromGitHub {
     owner = "mattwparas";
     repo = "helix";
-    rev = "69d8222d17d42be19d4610f74c756d9e172cef68";
-    hash = "sha256-QQuflhLeN+1tH2g7ob1N+DSnQaWDsRk0YzyX69QIX1k=";
+    rev = "03ad8a1b026c28f9ecec80c4d67151731ec9d5fc";
+    hash = "sha256-ifMz83gWOfZTxahD+kafCij2Z6SBDgntM/nCdN7OZEs=";
   };
 
-  cargoHash = "sha256-Dx+82EutywNJohvfTgoIQ3B6f2wQS9MkFyOBzXqngXM=";
+  cargoHash = "sha256-iKurrnsJw3x4QHNQYALinO39bw/XVAFJSdN/t8Nzq68=";
 
   nativeBuildInputs = [ installShellFiles ];
 
