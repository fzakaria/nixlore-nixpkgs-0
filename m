From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.scaleway-core: relax python-dateutil constraint
Date: Sat, 21 Nov 2026 22:09:21 +0000
Message-ID: <591501.patch.c8253ee4ef1f@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/c8253ee4ef1ff25344748fede7420b59964375ec
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scaleway-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scaleway-core/default.nix b/pkgs/development/python-modules/scaleway-core/default.nix
index fd87b69a0e6e..7333c5bfa26b 100644
--- a/pkgs/development/python-modules/scaleway-core/default.nix
+++ b/pkgs/development/python-modules/scaleway-core/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage (finalAttrs: {
     requests
   ];
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "scaleway_core" ];
