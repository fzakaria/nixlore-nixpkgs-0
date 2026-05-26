From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.exfat-raw: 0.1.1 -> 0.1.2
Date: Tue, 26 May 2026 19:14:18 +0000
Message-ID: <524550.patch.d98567571450@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/d985675714502099966b0c7e342f1ff1fcc7b9dc
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exfat-raw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
index 2f54aca7cf64..8b1407d17fa9 100644
--- a/pkgs/development/python-modules/exfat-raw/default.nix
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "exfat-raw";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MBanucu";
     repo = "exfat-raw";
     rev = "v${version}";
-    hash = "sha256-v3OKqzh8eLF0hh1pPc73EIELur94Dw9Ipd7oaR7D0+I=";
+    hash = "sha256-KcmLSjVMQd7UdUzWp1iWe0Tvf89l5VvSiLWvg9CZVjA=";
   };
 
   nativeBuildInputs = [ setuptools ];
