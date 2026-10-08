From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] pgdog: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:57 +0000
Message-ID: <571730.patch.4026f88f0c41@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/4026f88f0c41bbb7ca2d4ef60e9ba3bf8593817f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgdog/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
index aa060ffda249..22e6b209a3a6 100644
--- a/pkgs/by-name/pg/pgdog/package.nix
+++ b/pkgs/by-name/pg/pgdog/package.nix
@@ -45,8 +45,6 @@ rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
     openssl
   ];
 
-  strictDeps = true;
-
   # Several tests rely on networking
   doCheck = false;
 
