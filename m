From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabularis: 0.29.0 -> 0.30.0
Date: Sat, 31 Oct 2026 07:20:15 +0000
Message-ID: <581288.patch.b05f1e4bbf9d@nixpkgs.nixlore.dev>
In-Reply-To: <581288@nixpkgs.nixlore.dev>
References: <581288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581288/commits/b05f1e4bbf9d05e732ddd855cbfee2f41e075952
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabularis/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
index f2f25e09b8f9..52451e17b662 100644
--- a/pkgs/by-name/ta/tabularis/package.nix
+++ b/pkgs/by-name/ta/tabularis/package.nix
@@ -20,26 +20,26 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tabularis";
-  version = "0.29.0";
+  version = "0.30.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "TabularisDB";
     repo = "tabularis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u/sNbmUXHE76aOh/MgujuWXA0TOgnAcLgxcHRo3EJTI=";
+    hash = "sha256-KV/u7H56bqyN49lmhL9iz3H3IUCQdtg4NpcxgBg+mso=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-fJnlkmjSAlK5G7+y8LnEyW8IlRDP9kJqLC9wTEtzUq4=";
+  cargoHash = "sha256-WpcQ2Tli9T7+per1xrWQkUCGSrUaNA8Fu4HUmAgaEJM=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-/E40mIMYLSQhoE/uxO6I+X3qdTdiyNOGKk1vI3FhJtA=";
+    hash = "sha256-kucuLDfHJ1ckEyYRPWXNBb9Vj6KmDhnOsdv+dU2VkFU=";
   };
 
   postPatch = ''
