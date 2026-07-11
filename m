From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cell: 0.5.0 -> 0.5.1
Date: Sat, 11 Jul 2026 19:44:44 +0000
Message-ID: <540838.patch.556b88bd8d72@nixpkgs.nixlore.dev>
In-Reply-To: <540838@nixpkgs.nixlore.dev>
References: <540838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540838/commits/556b88bd8d72ac2b5930a655d6dac0c1bdb5e60e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cell/package.nix b/pkgs/by-name/ce/cell/package.nix
index 191570862f2b..7b1bc007c1f2 100644
--- a/pkgs/by-name/ce/cell/package.nix
+++ b/pkgs/by-name/ce/cell/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cell";
-  version = "0.5.0";
+  version = "0.5.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "garritfra";
     repo = "cell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J13D46ttG7KlePyFZYxqjaMF7ZR5m3nTJ8/GLm4VH5o=";
+    hash = "sha256-43E2EW3SS35VyJpOE7KdDz7XcOsn3V9aVglIW1vPgIE=";
   };
 
-  cargoHash = "sha256-ZQXyt/hL6wamGrFvmrShoUCTSGAo8V5CuejAzO5oCuU=";
+  cargoHash = "sha256-4qWI1dKv84Ga6A2ImkI3rRypqm+UkDNzD94Gxl43wj0=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
