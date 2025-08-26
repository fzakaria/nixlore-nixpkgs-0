From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peru: 1.3.3 -> 1.3.4
Date: Tue, 26 Aug 2025 04:13:34 +0000
Message-ID: <437002.patch.1ad681a3963f@nixpkgs.nixlore.dev>
In-Reply-To: <437002@nixpkgs.nixlore.dev>
References: <437002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437002/commits/1ad681a3963f81ff1fce03faaf118e7305bd54b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peru/package.nix b/pkgs/by-name/pe/peru/package.nix
index 32da97a9c703..2ea88f395292 100644
--- a/pkgs/by-name/pe/peru/package.nix
+++ b/pkgs/by-name/pe/peru/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "peru";
-  version = "1.3.3";
+  version = "1.3.4";
   pyproject = true;
 
   disabled = python3Packages.pythonOlder "3.5";
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
     owner = "buildinspace";
     repo = "peru";
     rev = version;
-    sha256 = "FCyR14jcFjI6epoFPNVyFZ4k1URZ1NraX1+ajVcCQ2A=";
+    sha256 = "sha256-ubkDB/McG2Tp3s0K5PbL6QpHbpqRLAUSHa7v+u/n6hI=";
   };
 
   build-system = with python3Packages; [ setuptools ];
