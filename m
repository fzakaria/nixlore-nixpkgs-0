From: "ElrohirGT" <45268815+ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/development/python-modules/openeo/default.nix
Date: Sat, 09 Aug 2025 05:53:21 +0000
Message-ID: <432186.patch.9f5c723313c2@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186/commits/9f5c723313c2ca6b963f0f2ce816195851dd4a47
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/python-modules/openeo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/openeo/default.nix b/pkgs/development/python-modules/openeo/default.nix
index af7ec0c5c856..01faf5da2d3d 100644
--- a/pkgs/development/python-modules/openeo/default.nix
+++ b/pkgs/development/python-modules/openeo/default.nix
@@ -15,6 +15,7 @@
   deprecated,
   xarray,
 }:
+
 buildPythonPackage rec {
   pname = "openeo";
   version = "0.43.0";
