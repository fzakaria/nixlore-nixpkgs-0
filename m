From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datasketch: 1.10.0 -> 2.0.0
Date: Sun, 12 Jul 2026 20:42:30 +0000
Message-ID: <541194.patch.c9065ff0cdaf@nixpkgs.nixlore.dev>
In-Reply-To: <541194@nixpkgs.nixlore.dev>
References: <541194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541194/commits/c9065ff0cdafd4ee4d4cf640bcb50f25c4e7e5cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasketch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasketch/default.nix b/pkgs/development/python-modules/datasketch/default.nix
index 3fa258565dbe..4c99dc9e51b1 100644
--- a/pkgs/development/python-modules/datasketch/default.nix
+++ b/pkgs/development/python-modules/datasketch/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datasketch";
-  version = "1.10.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ekzhu";
     repo = "datasketch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PSSu+ymAFWSsNRaAByGuUjoDSqzkiC0mwHpuD5YVFjA=";
+    hash = "sha256-1t14DDgToYaGHslIpaeunzIIuxE5DSKwvpKXMQPt9+U=";
   };
 
   postPatch = ''
