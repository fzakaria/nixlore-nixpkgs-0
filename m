From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] bitbake-setup: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:37 +0000
Message-ID: <571869.patch.8185cfedac58@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/8185cfedac58b92a58a04aed7ad912041bd830c1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitbake-setup/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitbake-setup/package.nix b/pkgs/by-name/bi/bitbake-setup/package.nix
index d37b04d9cb41..aa2a9d47df4b 100644
--- a/pkgs/by-name/bi/bitbake-setup/package.nix
+++ b/pkgs/by-name/bi/bitbake-setup/package.nix
@@ -13,8 +13,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   version = "2.19.0";
   format = "wheel";
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     pname = "bitbake_setup";
     inherit (finalAttrs) version;
