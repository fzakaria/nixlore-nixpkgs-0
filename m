From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel-hardening-checker: 0.6.10 -> 0.6.10.2
Date: Sun, 24 Aug 2025 22:04:19 +0000
Message-ID: <436587.patch.9de852868888@nixpkgs.nixlore.dev>
In-Reply-To: <436587@nixpkgs.nixlore.dev>
References: <436587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436587/commits/9de8528688881708b9548eee2d7a903080bb45bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kernel-hardening-checker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kernel-hardening-checker/package.nix b/pkgs/by-name/ke/kernel-hardening-checker/package.nix
index 3a740ab73db7..44ba1cfa0b13 100644
--- a/pkgs/by-name/ke/kernel-hardening-checker/package.nix
+++ b/pkgs/by-name/ke/kernel-hardening-checker/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "kernel-hardening-checker";
-  version = "0.6.10";
+  version = "0.6.10.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "a13xp0p0v";
     repo = "kernel-hardening-checker";
     rev = "v${version}";
-    hash = "sha256-gxDaOb14jFezxe/qHZF3e52o7obVL0WMIKxwIj3j5QY=";
+    hash = "sha256-9FhDDKTx/YwlEuGf7fgugC5tPgslzXZdlXCCfuM09Dg=";
   };
 
   build-system = with python3Packages; [ setuptools ];
