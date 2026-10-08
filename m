From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] amber-lsp: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:36:50 +0000
Message-ID: <571730.patch.a2f7cf971c41@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/a2f7cf971c4145d1b0e8140d86f57b532237af27
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lsp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
index e3fd263c7385..fd74a72b4682 100644
--- a/pkgs/by-name/am/amber-lsp/package.nix
+++ b/pkgs/by-name/am/amber-lsp/package.nix
@@ -17,7 +17,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-d5FJGeQol6NPVCbZ8F97s6jiV/JrbVJMcXwro2hBJfI=";
   };
 
-  strictDeps = true;
   nativeBuildInputs = [ makeWrapper ];
 
   cargoHash = "sha256-YSoNYjru/CWEYNqSkjCKFDps3XmmCRo4VaZ6n/7pI5A=";
