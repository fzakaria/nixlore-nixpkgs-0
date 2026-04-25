From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datasketch: 1.9.0 -> 1.10.0
Date: Sat, 25 Apr 2026 14:07:14 +0000
Message-ID: <513381.patch.fd6677e3872b@nixpkgs.nixlore.dev>
In-Reply-To: <513381@nixpkgs.nixlore.dev>
References: <513381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513381/commits/fd6677e3872b411b746fb9fdd8a332cf026f3593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasketch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasketch/default.nix b/pkgs/development/python-modules/datasketch/default.nix
index 8d2ff1f78571..3fa258565dbe 100644
--- a/pkgs/development/python-modules/datasketch/default.nix
+++ b/pkgs/development/python-modules/datasketch/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datasketch";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ekzhu";
     repo = "datasketch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ijBkbY6OioK5RP8zAeCnwlbrwE0OHa4tbEnCOabLTqs=";
+    hash = "sha256-PSSu+ymAFWSsNRaAByGuUjoDSqzkiC0mwHpuD5YVFjA=";
   };
 
   postPatch = ''
