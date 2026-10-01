From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] python3Packages.torchtitan: relax datasets dependency
Date: Thu, 01 Oct 2026 08:54:54 +0000
Message-ID: <568954.patch.c62bac7f72aa@nixpkgs.nixlore.dev>
In-Reply-To: <568954@nixpkgs.nixlore.dev>
References: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954/commits/c62bac7f72aa18d4282e46bb8f375e5def0faf11
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torchtitan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index f8fd8b61496a..f7721107e0f4 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "datasets"
     "spmd_types"
   ];
   dependencies = [
