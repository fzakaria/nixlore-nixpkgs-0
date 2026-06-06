From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bottleneck: re-enable previously-disabled tests
Date: Sat, 06 Jun 2026 15:10:24 +0000
Message-ID: <528833.patch.6874b4a20df5@nixpkgs.nixlore.dev>
In-Reply-To: <528833@nixpkgs.nixlore.dev>
References: <528833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528833/commits/6874b4a20df56ed9268db249144ded5f6d75aefc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bottleneck/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
index 0fc0f176ea4e..9d655d87f282 100644
--- a/pkgs/development/python-modules/bottleneck/default.nix
+++ b/pkgs/development/python-modules/bottleneck/default.nix
@@ -33,8 +33,6 @@ buildPythonPackage (finalAttrs: {
   preCheck = "pushd $out";
   postCheck = "popd";
 
-  disabledTests = [ "test_make_c_files" ];
-
   pythonImportsCheck = [ "bottleneck" ];
 
   meta = {
