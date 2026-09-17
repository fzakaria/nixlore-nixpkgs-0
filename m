From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/40] python3Packages.dataprep-ml: allow pandas 3
Date: Thu, 17 Sep 2026 21:42:16 +0000
Message-ID: <564353.patch.2510983f4377@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/2510983f43776869c2c15b5cd39c94d4302cf367
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataprep-ml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dataprep-ml/default.nix b/pkgs/development/python-modules/dataprep-ml/default.nix
index 1fef0c21b590..e00f4d86271f 100644
--- a/pkgs/development/python-modules/dataprep-ml/default.nix
+++ b/pkgs/development/python-modules/dataprep-ml/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
+    "pandas"
     "pydantic"
     "numpy"
   ];
