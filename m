From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py3nvml: fix libnvidia-ml filename
Date: Tue, 10 Feb 2026 01:19:51 +0000
Message-ID: <488917.patch.5804edf8ffc5@nixpkgs.nixlore.dev>
In-Reply-To: <488917@nixpkgs.nixlore.dev>
References: <488917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488917/commits/5804edf8ffc5e5b7cd7db91128fb44f6d7d29d90
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py3nvml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py3nvml/default.nix b/pkgs/development/python-modules/py3nvml/default.nix
index 7e20245990b6..509e6ab9714f 100644
--- a/pkgs/development/python-modules/py3nvml/default.nix
+++ b/pkgs/development/python-modules/py3nvml/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace py3nvml/py3nvml.py \
-      --replace-fail "libnvidia-ml.so.1" "${addDriverRunpath.driverLink}/lib/libnvidia-ml-so.1"
+      --replace-fail "libnvidia-ml.so.1" "${addDriverRunpath.driverLink}/lib/libnvidia-ml.so.1"
   '';
 
   build-system = [ setuptools ];
