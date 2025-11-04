From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel-hardening-checker: 0.6.10.2 -> 0.6.17.1
Date: Tue, 04 Nov 2025 19:53:48 +0000
Message-ID: <458572.patch.089f5fe7abe3@nixpkgs.nixlore.dev>
In-Reply-To: <458572@nixpkgs.nixlore.dev>
References: <458572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458572/commits/089f5fe7abe3fe4c6c68e82c35c05fc7ba17235a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kernel-hardening-checker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kernel-hardening-checker/package.nix b/pkgs/by-name/ke/kernel-hardening-checker/package.nix
index 44ba1cfa0b13..963204c92fda 100644
--- a/pkgs/by-name/ke/kernel-hardening-checker/package.nix
+++ b/pkgs/by-name/ke/kernel-hardening-checker/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "kernel-hardening-checker";
-  version = "0.6.10.2";
+  version = "0.6.17.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "a13xp0p0v";
     repo = "kernel-hardening-checker";
     rev = "v${version}";
-    hash = "sha256-9FhDDKTx/YwlEuGf7fgugC5tPgslzXZdlXCCfuM09Dg=";
+    hash = "sha256-wkRbiXHLtTDYBrxn9ZPxXMmWJiIBI5AImjFo6NVaKRM=";
   };
 
   build-system = with python3Packages; [ setuptools ];
