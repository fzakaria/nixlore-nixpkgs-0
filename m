From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] tectonic-unwrapped: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:38:27 +0000
Message-ID: <571730.patch.5c1436bfdd5f@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/5c1436bfdd5f373f29207d95eea1f5b2a0857398
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic-unwrapped/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 3e3d181b593d..328138bbf9cb 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -118,7 +118,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit (tectonic.passthru) tests;
   };
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
