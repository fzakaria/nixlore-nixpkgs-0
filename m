From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] cargo-typify: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:06 +0000
Message-ID: <571730.patch.e70218603ff2@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/e70218603ff217fb963b583481d1059a00f14a69
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-typify/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
index 9e0469f33a23..69989d628e87 100644
--- a/pkgs/by-name/ca/cargo-typify/package.nix
+++ b/pkgs/by-name/ca/cargo-typify/package.nix
@@ -34,8 +34,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "cargo-typify"
   ];
 
-  strictDeps = true;
-
   preCheck = ''
     # cargo-typify depends on rustfmt-wrapper, which requires RUSTFMT:
     export RUSTFMT="${lib.getExe rustfmt}"
