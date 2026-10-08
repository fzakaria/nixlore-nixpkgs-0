From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] tbtools: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:26 +0000
Message-ID: <571730.patch.b01b570c811f@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/b01b570c811fb9b47c8cb2aaa6094ad48822aa20
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tb/tbtools/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/tb/tbtools/package.nix b/pkgs/by-name/tb/tbtools/package.nix
index eaaf30835203..afe5ee596a9f 100644
--- a/pkgs/by-name/tb/tbtools/package.nix
+++ b/pkgs/by-name/tb/tbtools/package.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tbtools";
   version = "0.8.0";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
