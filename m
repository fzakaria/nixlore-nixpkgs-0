From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/48] diskbloom: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:09 +0000
Message-ID: <571819.patch.3183ee6f1e11@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/3183ee6f1e11fb9fa148803bb940643d6a3e9bed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskbloom/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/di/diskbloom/package.nix b/pkgs/by-name/di/diskbloom/package.nix
index cdd8bec90019..31d6f90ca247 100644
--- a/pkgs/by-name/di/diskbloom/package.nix
+++ b/pkgs/by-name/di/diskbloom/package.nix
@@ -9,7 +9,6 @@ buildGoModule (finalAttrs: {
   version = "0.1.0";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "Zingzy";
