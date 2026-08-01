From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.viser: relax trimesh
Date: Sat, 01 Aug 2026 00:57:43 +0000
Message-ID: <547943.patch.20f28c0c79a5@nixpkgs.nixlore.dev>
In-Reply-To: <547943@nixpkgs.nixlore.dev>
References: <547943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547943/commits/20f28c0c79a57519ee8b0926396212e9f7e9b809
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index e30bdac6d16a..3325d4bfffcb 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -173,6 +173,8 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     # rich<15.0.0,>=13.3.3 not satisfied by version 15.0.0
     "rich"
+    # trimesh<5.0.0,>=3.21.7 not satisfied by version 5.0.0
+    "trimesh"
   ];
 
   __darwinAllowLocalNetworking = true;
