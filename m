From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] emerald-legacy-launcher-unwrapped: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:18 +0000
Message-ID: <571730.patch.087642121612@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/08764212161287c5fd73e7135928ea20fdc4d6f5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix b/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix
index dac8db93318c..c89c8ced11bb 100644
--- a/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/em/emerald-legacy-launcher-unwrapped/package.nix
@@ -45,7 +45,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   nativeBuildInputs = [
     cargo-tauri.hook
