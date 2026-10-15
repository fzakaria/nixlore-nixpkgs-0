From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylsp-mypy: 0.8.0 -> 0.8.2
Date: Thu, 15 Oct 2026 06:12:13 +0000
Message-ID: <574269.patch.19bcd2276e2d@nixpkgs.nixlore.dev>
In-Reply-To: <574269@nixpkgs.nixlore.dev>
References: <574269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574269/commits/19bcd2276e2d3249025563b0f20cc62860065859
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsp-mypy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
index 0bf0967ca79f..d1d7a6cd5f6c 100644
--- a/pkgs/development/python-modules/pylsp-mypy/default.nix
+++ b/pkgs/development/python-modules/pylsp-mypy/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylsp-mypy";
-  version = "0.8.0";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pylsp_mypy";
     inherit (finalAttrs) version;
-    hash = "sha256-ANhur6TlRO6Bpzl57/GpmPvUDUrpwYIf6IAjMmp1bcI=";
+    hash = "sha256-bdQ8bCQIg/wDbltyhi0Dajz3Hf+EBqge7NiDHGvEYLU=";
   };
 
   build-system = [ setuptools ];
