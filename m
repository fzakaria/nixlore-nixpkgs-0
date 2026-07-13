From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ctxrs: 0.24.0 -> 0.25.0
Date: Mon, 13 Jul 2026 17:25:15 +0000
Message-ID: <541537.patch.b2ac7facedf7@nixpkgs.nixlore.dev>
In-Reply-To: <541537@nixpkgs.nixlore.dev>
References: <541537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541537/commits/b2ac7facedf74affcdca9f6568ef7b097cc75667
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ctxrs/ctx/compare/v0.24.0...v0.25.0

Changelog: https://github.com/ctxrs/ctx/releases/tag/v0.25.0
---
 pkgs/by-name/ct/ctxrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ct/ctxrs/package.nix b/pkgs/by-name/ct/ctxrs/package.nix
index 7c9cf6766605..441c8ef45720 100644
--- a/pkgs/by-name/ct/ctxrs/package.nix
+++ b/pkgs/by-name/ct/ctxrs/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ctxrs";
-  version = "0.24.0";
+  version = "0.25.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ctxrs";
     repo = "ctx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ctlDglcgUA34qxsOGxLktUS6cLUK0wMcnb3HrHjyz3Y=";
+    hash = "sha256-BaZvBlRE8PkUgacWDoNhR14YoenfKKKAoCZQUrv6TQk=";
   };
 
-  cargoHash = "sha256-868tSR3GjN/WvYHG738iBW0VwxnhndUxZ7fSo7OsFzo=";
+  cargoHash = "sha256-aOd7zN8U2w/nkoTxUUDrllngtUWZ/3KhGYIAJDa5F5w=";
 
   nativeBuildInputs = [
     pkg-config
