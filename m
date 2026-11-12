From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff: 0.17.4 -> 0.17.5
Date: Thu, 12 Nov 2026 19:30:48 +0000
Message-ID: <587328.patch.93c8a9a2dbb8@nixpkgs.nixlore.dev>
In-Reply-To: <587328@nixpkgs.nixlore.dev>
References: <587328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587328/commits/93c8a9a2dbb861f1f405ea652212c31915488d3a
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astral-sh/ruff/releases/tag/0.17.5
Diff: https://github.com/astral-sh/ruff/compare/0.17.4...0.17.5
---
 pkgs/by-name/ru/ruff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 069b5c7c62fa..14aaa282b82e 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -18,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruff";
-  version = "0.17.4";
+  version = "0.17.5";
 
   __structuredAttrs = true;
 
@@ -26,12 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "astral-sh";
     repo = "ruff";
     tag = finalAttrs.version;
-    hash = "sha256-63UsA1N75qOBkStpaZN7TjPZiZx0LuiL4fzjgVYS3Ek=";
+    hash = "sha256-0D/bM4GlcmjMbmSqwJw3qqYaJO3TKdC617u+qA3BLPk=";
   };
 
   cargoBuildFlags = [ "--package=ruff" ];
 
-  cargoHash = "sha256-N+xOMGpz1NIS7ZX/YwmJLCeK3/LEhXPGdUN2bZ7ZFR0=";
+  cargoHash = "sha256-VY8Ipl31rIKXOe0uxDfx/mo4ToRM3n25Q0I1GAeO5CI=";
 
   nativeBuildInputs = [
     installShellFiles
