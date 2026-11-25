From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.curio: 1.6-unstable-2024-04-11 -> 1.6-unstable-2025-12-21
Date: Wed, 25 Nov 2026 17:51:09 +0000
Message-ID: <593185.patch.2a99ddc23b89@nixpkgs.nixlore.dev>
In-Reply-To: <593185@nixpkgs.nixlore.dev>
References: <593185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593185/commits/2a99ddc23b895c143660924fa8c8d848bd59fe92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/curio/default.nix b/pkgs/development/python-modules/curio/default.nix
index b4549e50e766..5508bef1ab6b 100644
--- a/pkgs/development/python-modules/curio/default.nix
+++ b/pkgs/development/python-modules/curio/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "curio";
-  version = "1.6-unstable-2024-04-11";
+  version = "1.6-unstable-2025-12-21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dabeaz";
     repo = "curio";
-    rev = "148454621f9bd8dd843f591e87715415431f6979";
-    hash = "sha256-WLu7XF5wiVzBRQH1KRdAbhluTvGE7VvnRQUS0c3SUDk=";
+    rev = "c29701fbb8d0a7b8f28ea60639b36b75f5550366";
+    hash = "sha256-jnVyVPIczQs0Ec29HaB8cqL3EILfN5NF5+IkVMspFyo=";
   };
 
   build-system = [ setuptools ];
