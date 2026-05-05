From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wavefile: 1.6.2 -> 1.6.3
Date: Tue, 05 May 2026 14:24:52 +0000
Message-ID: <516884.patch.dde8b0f9aac5@nixpkgs.nixlore.dev>
In-Reply-To: <516884@nixpkgs.nixlore.dev>
References: <516884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516884/commits/dde8b0f9aac58832c8758ef32c90d1ec5ca81760
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wavefile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wavefile/default.nix b/pkgs/development/python-modules/wavefile/default.nix
index d34341a7c455..15c3e84b9f71 100644
--- a/pkgs/development/python-modules/wavefile/default.nix
+++ b/pkgs/development/python-modules/wavefile/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "wavefile";
-  version = "1.6.2";
+  version = "1.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vokimon";
     repo = "python-wavefile";
     tag = "python-wavefile-${version}";
-    hash = "sha256-TLSWhLARY+3sHkl2p3d3LDGzLu6DggjTJWFpyrwRXSI=";
+    hash = "sha256-7pJcdp2abNurTl/pwAEW4QAalK7okMOCwlRPmKLWad4=";
   };
 
   nativeBuildInputs = [ setuptools ];
