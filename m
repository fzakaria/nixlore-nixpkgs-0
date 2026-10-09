From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/64] python3Packages.pytorchviz: use unittestFlags
Date: Fri, 09 Oct 2026 10:56:15 +0000
Message-ID: <572090.patch.beca1ffe092f@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/beca1ffe092f034118fdb086fb868b29adcdb447
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorchviz/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorchviz/default.nix b/pkgs/development/python-modules/pytorchviz/default.nix
index a4bad9b38c43..6151c922f8d8 100644
--- a/pkgs/development/python-modules/pytorchviz/default.nix
+++ b/pkgs/development/python-modules/pytorchviz/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage {
     fsspec
   ];
 
-  unittestFlagsArray = [ "test/" ];
+  unittestFlags = [ "--start-directory=test" ];
 
   pythonImportsCheck = [ "torchviz" ];
 
