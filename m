From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgt-calc: 4.0.0 -> 4.1.0
Date: Fri, 27 Nov 2026 07:48:37 +0000
Message-ID: <594004.patch.4923dc5143db@nixpkgs.nixlore.dev>
In-Reply-To: <594004@nixpkgs.nixlore.dev>
References: <594004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594004/commits/4923dc5143db24cb608e6b663db16f56b79d274b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgt-calc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
index 2eab1fe9424c..c91bc3be3906 100644
--- a/pkgs/by-name/cg/cgt-calc/package.nix
+++ b/pkgs/by-name/cg/cgt-calc/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cgt-calc";
-  version = "4.0.0";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cgt-calc";
     repo = "capital-gains-calculator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VqrdPvBaQb+C6FNu+RggjtrF6zieB/DL/4rm+O2UjoU=";
+    hash = "sha256-Np7MirDbrUzfgIva+IP7WMyXrqfhU6gQWTrhYhA+xvo=";
   };
 
   patches = [
