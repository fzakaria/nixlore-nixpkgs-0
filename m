From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/47] python3Packages.pcapy-ng: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:31 +0000
Message-ID: <481668.patch.306b378ad041@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/306b378ad04196ff03649b5ea26929598388ced0
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pcapy-ng/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pcapy-ng/default.nix b/pkgs/development/python-modules/pcapy-ng/default.nix
index 719e2baf7856..27c97d004948 100644
--- a/pkgs/development/python-modules/pcapy-ng/default.nix
+++ b/pkgs/development/python-modules/pcapy-ng/default.nix
@@ -6,7 +6,6 @@
   libpcap,
   pkgconfig,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -36,7 +35,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pcapy" ];
 
-  doCheck = pythonOlder "3.10";
+  doCheck = false;
 
   enabledTestPaths = [ "pcapytests.py" ];
 
