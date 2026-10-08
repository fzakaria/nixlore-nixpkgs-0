From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] graphlan: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:19 +0000
Message-ID: <571869.patch.855722a42ab9@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/855722a42ab9501ccdfe7983dcc7f1b94b447c03
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphlan/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gr/graphlan/package.nix b/pkgs/by-name/gr/graphlan/package.nix
index e49f5eb6f7f6..fc4d1c2dacfc 100644
--- a/pkgs/by-name/gr/graphlan/package.nix
+++ b/pkgs/by-name/gr/graphlan/package.nix
@@ -21,7 +21,6 @@ python3Packages.buildPythonApplication {
     sed -i 's|biopython==|biopython>=|' setup.py
   '';
 
-  __structuredAttrs = true;
   build-system = with python3Packages; [ setuptools ];
   dependencies = with python3Packages; [
     biopython
