From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyintelliclima: 0.2.2 -> 0.3.1
Date: Fri, 27 Mar 2026 12:37:59 +0000
Message-ID: <504088.patch.6879430774ca@nixpkgs.nixlore.dev>
In-Reply-To: <504088@nixpkgs.nixlore.dev>
References: <504088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504088/commits/6879430774ca0ba4d930cf4fa48bfea06df84175
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyintelliclima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyintelliclima/default.nix b/pkgs/development/python-modules/pyintelliclima/default.nix
index 5a95e7d0dcc8..0880ae038b66 100644
--- a/pkgs/development/python-modules/pyintelliclima/default.nix
+++ b/pkgs/development/python-modules/pyintelliclima/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyintelliclima";
-  version = "0.2.2";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvdinth";
     repo = "pyintelliclima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gfOfEc39o4JAdvr6GI9ly5AuRV+sseCvWY/jNAh1A5M=";
+    hash = "sha256-EHcnrynvNIfo31vZyh8tS/5JfFuEQGVlYzu4XyD3XCI=";
   };
 
   pythonRelaxDeps = [ "dacite" ];
