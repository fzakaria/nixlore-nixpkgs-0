From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] python314Packages.ovmfvartool: fix version date
Date: Fri, 07 Aug 2026 01:25:58 +0000
Message-ID: <550063.patch.50405ce396b8@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/50405ce396b8091664c20ec6d2509dcd92585cc6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/baloo/ovmfvartool/commit/6a17190131bf44699ea27815543a65efff880142 was made at 2025-10-26
---
 pkgs/development/python-modules/ovmfvartool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ovmfvartool/default.nix b/pkgs/development/python-modules/ovmfvartool/default.nix
index 9518d6703921..a8269c97eecf 100644
--- a/pkgs/development/python-modules/ovmfvartool/default.nix
+++ b/pkgs/development/python-modules/ovmfvartool/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "ovmfvartool";
-  version = "unstable-2022-09-04";
+  version = "unstable-2025-10-26";
   format = "setuptools";
 
   src = fetchFromGitHub {
