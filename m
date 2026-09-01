From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-patina: 1.9.0 -> 1.10.0
Date: Tue, 01 Sep 2026 12:16:38 +0000
Message-ID: <558773.patch.e26fa6d8a136@nixpkgs.nixlore.dev>
In-Reply-To: <558773@nixpkgs.nixlore.dev>
References: <558773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558773/commits/e26fa6d8a1360251111e13eb45b4233598b7175a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-patina/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
index adf853372dda..eaca4f3e270a 100644
--- a/pkgs/by-name/zs/zsh-patina/package.nix
+++ b/pkgs/by-name/zs/zsh-patina/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zsh-patina";
-  version = "1.9.0";
+  version = "1.10.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "michel-kraemer";
     repo = "zsh-patina";
     tag = finalAttrs.version;
-    hash = "sha256-WVlv+bYFTQ3RG3m2NnG13kMoslXzcPr8CpFWwAOcNBA=";
+    hash = "sha256-uJlJCVe3jt4xIZAb5TMgkcva2WVKBQ2zVavHmpvG26s=";
   };
 
-  cargoHash = "sha256-A946sab9GDBdoNAWH7AN10lEhHNnHnCnNzQgnEcQ8QI=";
+  cargoHash = "sha256-ISp1im8yJ+V8nV3H33Yzn+2X2tZgX0UArFLVmvKJuoA=";
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
