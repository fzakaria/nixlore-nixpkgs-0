From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/59] python3Packages.nvtx: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:48 +0000
Message-ID: <584769.patch.7232a8b716ab@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/7232a8b716abbfdb3d62c7e35b4c4e0ac7f0366f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvtx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvtx/default.nix b/pkgs/development/python-modules/nvtx/default.nix
index c17cacd84e2b..ed3bde557600 100644
--- a/pkgs/development/python-modules/nvtx/default.nix
+++ b/pkgs/development/python-modules/nvtx/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage (finalAttrs: {
   pname = "nvtx";
   version = nvtx.pythonVersion;
   pyproject = true;
-  __structuredAttrs = true;
 
   # Built from python/ in the NVTX source, against the C headers in c/include next to it; nothing from the C/C++ build
   # is used.
