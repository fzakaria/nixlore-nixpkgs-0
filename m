From: "ElrohirGT" <45268815+ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/python-modules/openeo/default.nix
Date: Sat, 09 Aug 2025 05:53:20 +0000
Message-ID: <432186.patch.be0649ac679e@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186/commits/be0649ac679eb3a52732573fbdeb3167f023ceeb
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/development/python-modules/openeo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/openeo/default.nix b/pkgs/development/python-modules/openeo/default.nix
index c0f3267919c3..af7ec0c5c856 100644
--- a/pkgs/development/python-modules/openeo/default.nix
+++ b/pkgs/development/python-modules/openeo/default.nix
@@ -29,7 +29,9 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = true;
+
   build-system = [ setuptools ];
+
   dependencies = [
     requests
     urllib3
