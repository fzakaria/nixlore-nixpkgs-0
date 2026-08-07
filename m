From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.itkwasm-downsample-wasi: 1.8.1 -> 2.0.0
Date: Fri, 07 Aug 2026 08:36:45 +0000
Message-ID: <550116.patch.0b5db1614f78@nixpkgs.nixlore.dev>
In-Reply-To: <550116@nixpkgs.nixlore.dev>
References: <550116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550116/commits/0b5db1614f782e32fb4649c6591e885746e9af7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/itkwasm-downsample-wasi/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix b/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix
index 71b72fdf8a28..7622612ffa21 100644
--- a/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix
+++ b/pkgs/development/python-modules/itkwasm-downsample-wasi/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "itkwasm-downsample-wasi";
-  version = "1.8.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "itkwasm_downsample_wasi";
     inherit (finalAttrs) version;
-    hash = "sha256-OykKkZRlRGDw+SsK69z6dqh6LY7eUlyHGdZwmkKsMKQ=";
+    hash = "sha256-5vqw+sb9Zb0npYiDtzUla3JT5zEimOD5gAnwxcYi4cM=";
   };
 
   build-system = [
