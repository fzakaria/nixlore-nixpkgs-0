From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.verilogae: 24.0.0mob-unstable-2025-07-21 -> 24.0.0mob
Date: Fri, 05 Sep 2025 14:35:03 +0000
Message-ID: <440439.patch.5d2011ce1d6e@nixpkgs.nixlore.dev>
In-Reply-To: <440439@nixpkgs.nixlore.dev>
References: <440439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440439/commits/5d2011ce1d6eaffe25495c45f9c56f959fd5f2ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/verilogae/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index b56db61dc137..9ad30ee6b025 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "verilogae";
-  version = "24.0.0mob-unstable-2025-07-21";
+  version = "24.0.0mob";
   pyproject = true;
 
   stdenv = llvmPackages.stdenv;
