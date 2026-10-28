From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysunspec2: 1.3.6 -> 1.3.7
Date: Wed, 28 Oct 2026 11:30:46 +0000
Message-ID: <580012.patch.7311bedbf43e@nixpkgs.nixlore.dev>
In-Reply-To: <580012@nixpkgs.nixlore.dev>
References: <580012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580012/commits/7311bedbf43ef8dbcb798ab4e1828e90f5aa3ce1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysunspec2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysunspec2/default.nix b/pkgs/development/python-modules/pysunspec2/default.nix
index b47c311c0fe8..2f0b52c869fd 100644
--- a/pkgs/development/python-modules/pysunspec2/default.nix
+++ b/pkgs/development/python-modules/pysunspec2/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAtrs: {
   pname = "pysunspec2";
-  version = "1.3.6";
+  version = "1.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sunspec";
     repo = "pysunspec2";
     tag = "v${finalAtrs.version}";
-    hash = "sha256-9VZy0QwMh9JK0DpECRMhF279lo125Dq1AUaa6gtHuV0=";
+    hash = "sha256-N5OBzH1DSHhS2/fGvxEoISbX96Z8h+m2FDQPfpkr0VA=";
     fetchSubmodules = true;
   };
 
