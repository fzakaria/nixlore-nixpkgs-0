From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hpccm: 26.1.0 -> 26.5.0
Date: Sat, 30 May 2026 00:47:17 +0000
Message-ID: <525788.patch.0bcdf6080781@nixpkgs.nixlore.dev>
In-Reply-To: <525788@nixpkgs.nixlore.dev>
References: <525788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525788/commits/0bcdf608078114f9de64df54231be9c49f661a17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hpccm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hpccm/default.nix b/pkgs/development/python-modules/hpccm/default.nix
index 5c3d2a23a176..413acb86cf26 100644
--- a/pkgs/development/python-modules/hpccm/default.nix
+++ b/pkgs/development/python-modules/hpccm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "hpccm";
-  version = "26.1.0";
+  version = "26.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "hpc-container-maker";
     tag = "v${version}";
-    hash = "sha256-ITmq031/I4nKU4te9hio/H03Kz1IAfqTejDWUfsGL+g=";
+    hash = "sha256-VH5hA9VEOfuUgvQG0aAdyvLslRkg3KV6wlzWnCQhGKE=";
   };
 
   build-system = [ setuptools ];
