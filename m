From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/48] wuffs: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:44 +0000
Message-ID: <571819.patch.93c6b87af990@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/93c6b87af990067f495c42a3bcf5cd04cbf863d9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wu/wuffs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
index 525c00ecf30c..cc3002541f3e 100644
--- a/pkgs/by-name/wu/wuffs/package.nix
+++ b/pkgs/by-name/wu/wuffs/package.nix
@@ -35,7 +35,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
-  strictDeps = true;
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   subPackages = [
