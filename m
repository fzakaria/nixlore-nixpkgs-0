From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cell: 0.5.1 -> 0.5.2
Date: Wed, 02 Dec 2026 19:24:33 +0000
Message-ID: <596771.patch.7abfe92b56da@nixpkgs.nixlore.dev>
In-Reply-To: <596771@nixpkgs.nixlore.dev>
References: <596771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596771/commits/7abfe92b56da5fadec4201d56a6772d3118a4f97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cell/package.nix b/pkgs/by-name/ce/cell/package.nix
index 7b1bc007c1f2..2b69dba67bb6 100644
--- a/pkgs/by-name/ce/cell/package.nix
+++ b/pkgs/by-name/ce/cell/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cell";
-  version = "0.5.1";
+  version = "0.5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "garritfra";
     repo = "cell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-43E2EW3SS35VyJpOE7KdDz7XcOsn3V9aVglIW1vPgIE=";
+    hash = "sha256-MQOKuOQpo3uH3ERWsaOSzIszDKe2UFHOysXRGMK+X88=";
   };
 
-  cargoHash = "sha256-4qWI1dKv84Ga6A2ImkI3rRypqm+UkDNzD94Gxl43wj0=";
+  cargoHash = "sha256-F1XuremAuk6qYdLX9zUfqMj6g0WO4fUWLcQkaZPoZW0=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
