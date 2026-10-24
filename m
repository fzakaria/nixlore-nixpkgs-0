From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odsparsator: 1.16.0 -> 1.17.0
Date: Sat, 24 Oct 2026 07:13:49 +0000
Message-ID: <578189.patch.b884e46238df@nixpkgs.nixlore.dev>
In-Reply-To: <578189@nixpkgs.nixlore.dev>
References: <578189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578189/commits/b884e46238dfcdf3c1d2be0be270005cce12ab0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odsparsator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odsparsator/default.nix b/pkgs/development/python-modules/odsparsator/default.nix
index 50adbdc36caf..5002257172d2 100644
--- a/pkgs/development/python-modules/odsparsator/default.nix
+++ b/pkgs/development/python-modules/odsparsator/default.nix
@@ -8,14 +8,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "odsparsator";
-  version = "1.16.0";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jdum";
     repo = "odsparsator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f/xrIcERB+rPK27lG+R2Dfy0/Qemqgn9PIch7KE17gs=";
+    hash = "sha256-RM0wFFdJh+6qxIW4akKsEhTMbg04xl02wfsbLnahU8E=";
   };
 
   build-system = [ uv-build ];
