From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorly: 0.9.0 -> 0.10.0
Date: Fri, 16 Oct 2026 12:15:31 +0000
Message-ID: <574817.patch.b34ce2956cdf@nixpkgs.nixlore.dev>
In-Reply-To: <574817@nixpkgs.nixlore.dev>
References: <574817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574817/commits/b34ce2956cdfd6861b42df67b77424b01d404cb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorly/default.nix b/pkgs/development/python-modules/tensorly/default.nix
index 2516cb3ed7f8..bb197e209758 100644
--- a/pkgs/development/python-modules/tensorly/default.nix
+++ b/pkgs/development/python-modules/tensorly/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "tensorly";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tensorly";
     repo = "tensorly";
     tag = version;
-    hash = "sha256-A6Zlp8fa7XFgf4qpg7SEtNLlYSNtDGLuRUEfzD+crQc=";
+    hash = "sha256-7jtEuD8mR7VUZI7EC5XyKrMyZM0bkGtL31Qalyk9vkI=";
   };
 
   build-system = [ setuptools ];
