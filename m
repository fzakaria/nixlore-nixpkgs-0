From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weblate: unpin rapidfuzz
Date: Wed, 27 Aug 2025 15:51:37 +0000
Message-ID: <437560.patch.1c0cd6484a87@nixpkgs.nixlore.dev>
In-Reply-To: <437560@nixpkgs.nixlore.dev>
References: <437560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437560/commits/1c0cd6484a879a39b18874ad3adb3d05cf386b6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 82f83e075713..2915bd0c893e 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -67,6 +67,10 @@ python.pkgs.buildPythonApplication rec {
       ${python.pythonOnBuildForHost.interpreter} manage.py compress
     '';
 
+  pythonRelaxDeps = [
+    "rapidfuzz"
+  ];
+
   dependencies =
     with python.pkgs;
     [
