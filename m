From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] nixfmt-rs: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:48 +0000
Message-ID: <571730.patch.0e7c8edee5ac@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/0e7c8edee5ac8fd529697599b193541c0b9a6426
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixfmt-rs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixfmt-rs/package.nix b/pkgs/by-name/ni/nixfmt-rs/package.nix
index 23595b824255..eb362046f1c0 100644
--- a/pkgs/by-name/ni/nixfmt-rs/package.nix
+++ b/pkgs/by-name/ni/nixfmt-rs/package.nix
@@ -15,7 +15,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.5.3";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
