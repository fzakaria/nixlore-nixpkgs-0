From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cocotb-bus: unstable-2025-11-03 -> 0.2.1
Date: Sun, 16 Nov 2025 19:08:32 +0000
Message-ID: <462327.patch.84cf2a5f1807@nixpkgs.nixlore.dev>
In-Reply-To: <462327@nixpkgs.nixlore.dev>
References: <462327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462327/commits/84cf2a5f1807f914430224494351059649b0757e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cocotb-bus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cocotb-bus/default.nix b/pkgs/development/python-modules/cocotb-bus/default.nix
index c817ebc5a3f2..002d1dbb69a1 100644
--- a/pkgs/development/python-modules/cocotb-bus/default.nix
+++ b/pkgs/development/python-modules/cocotb-bus/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage {
   pname = "cocotb-bus";
-  version = "unstable-2025-11-03";
+  version = "0.2.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
