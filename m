From: "Shivashis Padhi" <shivashispadhi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylibjpeg-data: Don't strip data files
Date: Sat, 10 Oct 2026 10:58:42 +0000
Message-ID: <572451.patch.25c4f3176880@nixpkgs.nixlore.dev>
In-Reply-To: <572451@nixpkgs.nixlore.dev>
References: <572451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572451/commits/25c4f31768801d291cd14a85360e9c8eb05270d9
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibjpeg-data/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pylibjpeg-data/default.nix b/pkgs/development/python-modules/pylibjpeg-data/default.nix
index ac3af86075a4..be63329624a6 100644
--- a/pkgs/development/python-modules/pylibjpeg-data/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg-data/default.nix
@@ -20,6 +20,7 @@ buildPythonPackage {
   build-system = [ flit-core ];
 
   doCheck = false; # no tests
+  dontStrip = true; # package consists only of data files
 
   pythonImportsCheck = [
     "ljdata"
