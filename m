From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] pikpaktui: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:59 +0000
Message-ID: <571730.patch.da3247bcf66c@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/da3247bcf66c7ec93b9da1541e5a7c53d3657973
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pikpaktui/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pi/pikpaktui/package.nix b/pkgs/by-name/pi/pikpaktui/package.nix
index 69c0e3f5343f..ce5d9803a563 100644
--- a/pkgs/by-name/pi/pikpaktui/package.nix
+++ b/pkgs/by-name/pi/pikpaktui/package.nix
@@ -12,7 +12,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pikpaktui";
   version = "0.0.56";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
