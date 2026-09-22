From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volatility3: 2.28.0 -> 2.28.2
Date: Tue, 22 Sep 2026 15:08:06 +0000
Message-ID: <565885.patch.ab1e06076787@nixpkgs.nixlore.dev>
In-Reply-To: <565885@nixpkgs.nixlore.dev>
References: <565885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565885/commits/ab1e060767878f38b622d135598b9662c73ef3ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/volatility3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index 8c7fc6eca9e0..59e2f10d4d91 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "volatility3";
-  version = "2.28.0";
+  version = "2.28.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "volatilityfoundation";
     repo = "volatility3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QO3rwGlVRBWEjReIGRDTK0LPVFN+4omkvxITaFC+5e0=";
+    hash = "sha256-UQgWJhxu7ETnVvd2Q1owiSsgi7+sIISgEcu/Zn+tny0=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
