From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrtlsdr: 0.5.0 -> 0.5.1
Date: Fri, 16 Oct 2026 23:47:20 +0000
Message-ID: <575041.patch.362146b76c77@nixpkgs.nixlore.dev>
In-Reply-To: <575041@nixpkgs.nixlore.dev>
References: <575041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575041/commits/362146b76c77cfe4ee49f80e6ff1e3346db36b40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrtlsdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrtlsdr/default.nix b/pkgs/development/python-modules/pyrtlsdr/default.nix
index 119e18c7b6c7..84340ffc4f06 100644
--- a/pkgs/development/python-modules/pyrtlsdr/default.nix
+++ b/pkgs/development/python-modules/pyrtlsdr/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyrtlsdr";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-I9EevRtoCz5qKpJrc95P/ocssf/thwHyV80cRtGoQKw=";
+    hash = "sha256-9fXB19nl+YCVwD8UMfLzm+RfVMweFwLMCJGr4Hsy5Ls=";
   };
 
   build-system = [ setuptools ];
