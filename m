From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyro5: 5.16 -> 5.17
Date: Fri, 26 Jun 2026 15:36:11 +0000
Message-ID: <535710.patch.b5b1417f639f@nixpkgs.nixlore.dev>
In-Reply-To: <535710@nixpkgs.nixlore.dev>
References: <535710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535710/commits/b5b1417f639f0e865e66e50a04097e10290446c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyro5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyro5/default.nix b/pkgs/development/python-modules/pyro5/default.nix
index 36d4674830e7..e1980d8adcc7 100644
--- a/pkgs/development/python-modules/pyro5/default.nix
+++ b/pkgs/development/python-modules/pyro5/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyro5";
-  version = "5.16";
+  version = "5.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irmen";
     repo = "Pyro5";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8ORwfzPpcNQdGRNe1EnY0A/+9itmSY3ouvreOcc18u8=";
+    hash = "sha256-WVvUh/XPk+/1iRARAVD3fgmlJu60DZps7kRaZxuiwBo=";
   };
 
   build-system = [ setuptools ];
