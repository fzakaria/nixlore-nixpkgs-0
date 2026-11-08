From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/59] python3Packages.arch: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:25 +0000
Message-ID: <584769.patch.6c9a76873260@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/6c9a7687326066cc82839906c69ca0a3e9c50b0a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arch/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/arch/default.nix b/pkgs/development/python-modules/arch/default.nix
index e2b93ab1ce0c..2d2608b54777 100644
--- a/pkgs/development/python-modules/arch/default.nix
+++ b/pkgs/development/python-modules/arch/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage (finalAttrs: {
   pname = "arch";
   version = "8.0.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bashtage";
