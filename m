From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] mslicer: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:43 +0000
Message-ID: <571730.patch.ae9074bfaced@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/ae9074bfaced84ca9f1fe438d93c072e1eed65b0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mslicer/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ms/mslicer/package.nix b/pkgs/by-name/ms/mslicer/package.nix
index 9ca44c3ef6c7..f062635b7ee5 100644
--- a/pkgs/by-name/ms/mslicer/package.nix
+++ b/pkgs/by-name/ms/mslicer/package.nix
@@ -61,8 +61,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Build all binaries (e.g. the cli `slicer`) -- not just the default `mslicer` GUI application:
   cargoBuildFlags = [ "--workspace" ];
 
-  strictDeps = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
