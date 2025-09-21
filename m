From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.spsdk-mcu-link: relax hidapi
Date: Sun, 21 Sep 2025 13:15:11 +0000
Message-ID: <444959.patch.f6787886fc47@nixpkgs.nixlore.dev>
In-Reply-To: <444959@nixpkgs.nixlore.dev>
References: <444959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444959/commits/f6787886fc476684688dca84cdfa0c996cce8238
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk-mcu-link/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/spsdk-mcu-link/default.nix b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
index 9ecd2deaa544..736370c78304 100644
--- a/pkgs/development/python-modules/spsdk-mcu-link/default.nix
+++ b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage rec {
   ];
 
   pythonRelaxDeps = [
+    "hidapi"
     "pyusb"
   ];
 
