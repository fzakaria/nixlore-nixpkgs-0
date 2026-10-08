From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] qownnotes-tui: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:06 +0000
Message-ID: <571730.patch.0fa889579701@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/0fa889579701c205d7fb1fb2de78db315c00c399
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes-tui/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes-tui/package.nix b/pkgs/by-name/qo/qownnotes-tui/package.nix
index 84420d6d4dae..10dbb1531a82 100644
--- a/pkgs/by-name/qo/qownnotes-tui/package.nix
+++ b/pkgs/by-name/qo/qownnotes-tui/package.nix
@@ -23,8 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-NJIyuBq+PCH7qbQedYB9J+80vw5UEcAh8zQJbtycrH0=";
 
-  strictDeps = true;
-
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
