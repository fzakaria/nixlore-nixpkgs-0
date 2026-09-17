From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-webencodings: 0.6.0.20260827 -> 0.6.0.20260907
Date: Thu, 17 Sep 2026 14:15:33 +0000
Message-ID: <564223.patch.ae69cb191269@nixpkgs.nixlore.dev>
In-Reply-To: <564223@nixpkgs.nixlore.dev>
References: <564223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564223/commits/ae69cb1912692316bffb5af25d4e69517e32a5e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/types-webencodings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-webencodings/default.nix b/pkgs/development/python-modules/types-webencodings/default.nix
index e40b11b53324..aa843a73b8ba 100644
--- a/pkgs/development/python-modules/types-webencodings/default.nix
+++ b/pkgs/development/python-modules/types-webencodings/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-webencodings";
-  version = "0.6.0.20260827";
+  version = "0.6.0.20260907";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_webencodings";
     inherit (finalAttrs) version;
-    hash = "sha256-t6jOaBQa4NMY+8R5E38o3CRbpXiuB/bsbONbKU8Ez0E=";
+    hash = "sha256-76hbxRFEGe1FrsInylBRzKY/o+K9E/z3kBfuQQdgPvw=";
   };
 
   build-system = [ setuptools ];
