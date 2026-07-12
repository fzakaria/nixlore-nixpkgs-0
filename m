From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.aiohomematic: use __structuredAttrs
Date: Sun, 12 Jul 2026 18:37:49 +0000
Message-ID: <541139.patch.6252b63db280@nixpkgs.nixlore.dev>
In-Reply-To: <541139@nixpkgs.nixlore.dev>
References: <541139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541139/commits/6252b63db2800e851cedc3d3d54d6006d570a746
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohomematic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index 5616fe089c26..8e98c2ff23c6 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -21,6 +21,7 @@ buildPythonPackage (finalAttrs: {
   pname = "aiohomematic";
   version = "2026.7.6";
   pyproject = true;
+  __structuredAttrs = true;
 
   disabled = pythonOlder "3.14";
 
