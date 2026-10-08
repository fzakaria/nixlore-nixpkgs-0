From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] aqtinstall: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:27 +0000
Message-ID: <571869.patch.044f5bebb894@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/044f5bebb894de3bd0b39d4687e307bc7c523465
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqtinstall/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aq/aqtinstall/package.nix b/pkgs/by-name/aq/aqtinstall/package.nix
index 978f4c5e48df..13fea465917d 100644
--- a/pkgs/by-name/aq/aqtinstall/package.nix
+++ b/pkgs/by-name/aq/aqtinstall/package.nix
@@ -9,7 +9,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "aqtinstall";
   version = "3.3.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "miurahr";
