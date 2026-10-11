From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fenics-ufl: 2026.1.0 -> 2026.2.1
Date: Sun, 11 Oct 2026 13:58:08 +0000
Message-ID: <572818.patch.acdc2e05d92d@nixpkgs.nixlore.dev>
In-Reply-To: <572818@nixpkgs.nixlore.dev>
References: <572818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572818/commits/acdc2e05d92d453e0b40387e0c41b43aa6d7ed5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fenics-ufl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ufl/default.nix b/pkgs/development/python-modules/fenics-ufl/default.nix
index 53cd87f976ce..7cf1ded428fd 100644
--- a/pkgs/development/python-modules/fenics-ufl/default.nix
+++ b/pkgs/development/python-modules/fenics-ufl/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-ufl";
-  version = "2026.1.0";
+  version = "2026.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "ufl";
     tag = finalAttrs.version;
-    hash = "sha256-FwU9QmkyYuUfxt4v8sHFv+YNHldx1g0e/TDezijTUb4=";
+    hash = "sha256-ewtApx/dJ8K7fRE0+X+nz1twBE4qS+7cfhCOcEDe2LU=";
   };
 
   build-system = [
