From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.eth-hash: 0.7.1 -> 0.8.0
Date: Tue, 17 Nov 2026 09:42:24 +0000
Message-ID: <589427.patch.933625fe4a24@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/933625fe4a249e3f837672d4a70ad34a5b5a1095
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ethereum/eth-hash/blob/v0.8.0/docs/release_notes.rst
---
 pkgs/development/python-modules/eth-hash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
index bb6598ee9600..b1613d32de01 100644
--- a/pkgs/development/python-modules/eth-hash/default.nix
+++ b/pkgs/development/python-modules/eth-hash/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "eth-hash";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-hash";
     tag = "v${version}";
-    hash = "sha256-91jWZDqrd7ZZlM0D/3sDokJ26NiAQ3gdeBebTV1Lq8s=";
+    hash = "sha256-pyh3rK4jE+wnmP01NxgIgVoKAo5Vf4h6b44+MsKjn7w=";
   };
 
   build-system = [ setuptools ];
