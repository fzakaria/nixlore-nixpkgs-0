From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spidev: 3.7 -> 3.8
Date: Tue, 16 Sep 2025 22:58:36 +0000
Message-ID: <443592.patch.9f82683bdc36@nixpkgs.nixlore.dev>
In-Reply-To: <443592@nixpkgs.nixlore.dev>
References: <443592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443592/commits/9f82683bdc367c8414ff1619e4a21767d517c1d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spidev/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spidev/default.nix b/pkgs/development/python-modules/spidev/default.nix
index 346ebc5a60e6..56c429d9b9ee 100644
--- a/pkgs/development/python-modules/spidev/default.nix
+++ b/pkgs/development/python-modules/spidev/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "spidev";
-  version = "3.7";
+  version = "3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doceme";
     repo = "py-spidev";
     tag = "v${version}";
-    hash = "sha256-XLCWuLjBpsEGjP3yUNbFMxJQ1m9S7TY0LfVVteUU2bY=";
+    hash = "sha256-ysOLZWsMiHjPxQ7fMWsywp44vkNGFGH8n6X7zk7XQck=";
   };
 
   build-system = [ setuptools ];
