From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cocotb-bus: unstable-2025-11-03 -> 0.3.0
Date: Sun, 23 Nov 2025 11:04:57 +0000
Message-ID: <464227.patch.f7a8546d3fbb@nixpkgs.nixlore.dev>
In-Reply-To: <464227@nixpkgs.nixlore.dev>
References: <464227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464227/commits/f7a8546d3fbb9f31b74b4d887b2965707a3a8057
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cocotb-bus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cocotb-bus/default.nix b/pkgs/development/python-modules/cocotb-bus/default.nix
index c817ebc5a3f2..4385817d8026 100644
--- a/pkgs/development/python-modules/cocotb-bus/default.nix
+++ b/pkgs/development/python-modules/cocotb-bus/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage {
   pname = "cocotb-bus";
-  version = "unstable-2025-11-03";
+  version = "0.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
