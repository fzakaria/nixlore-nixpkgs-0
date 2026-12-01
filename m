From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-dts2repl: 0-unstable-2026-11-20 -> 0-unstable-2026-12-01
Date: Tue, 01 Dec 2026 22:06:14 +0000
Message-ID: <596306.patch.2b71b39d4585@nixpkgs.nixlore.dev>
In-Reply-To: <596306@nixpkgs.nixlore.dev>
References: <596306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596306/commits/2b71b39d4585c8c9710762cdb79c986c3aaa454a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update adds Andes PLIC and PLMT models, standalone RISC-V machine
timers, support for the reg-offset property, a fix for SPI NOR node
addresses, and SiLabs SiXG301 peripheral mappings.

Changes: https://github.com/antmicro/dts2repl/compare/40e95a3b4f23...e0c6e26ef925

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 551e27275b7c20e102c5256e87a236e87fe247d2)
---
 pkgs/by-name/re/renode-dts2repl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-dts2repl/package.nix b/pkgs/by-name/re/renode-dts2repl/package.nix
index 2d2725e99acc..ef7b5bf0ce63 100644
--- a/pkgs/by-name/re/renode-dts2repl/package.nix
+++ b/pkgs/by-name/re/renode-dts2repl/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "renode-dts2repl";
-  version = "0-unstable-2026-11-20";
+  version = "0-unstable-2026-12-01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "antmicro";
     repo = "dts2repl";
-    rev = "40e95a3b4f23e067bf11c62d141118101278e1b7";
-    hash = "sha256-r+GbstcwEjce+ABjE3gA9lbqSF4VAUS1Nm5L3uWtriQ=";
+    rev = "e0c6e26ef9251635405d61b1d878fb29f3acc0eb";
+    hash = "sha256-vtGCPIAEm+PE6QN7hv7CrGkaLk/2xpFEwt1kkHy/E1k=";
   };
 
   nativeBuildInputs = [
