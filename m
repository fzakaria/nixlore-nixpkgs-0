From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mycli: 1.31.2 -> 1.41.1
Date: Mon, 17 Nov 2025 06:16:00 +0000
Message-ID: <462486.patch.4cfa89724a4b@nixpkgs.nixlore.dev>
In-Reply-To: <462486@nixpkgs.nixlore.dev>
References: <462486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462486/commits/4cfa89724a4be2cf2cc37d3854ffaf8163e0cfe7
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index c902ed3eaa64..21813df060da 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mycli";
-  version = "1.31.2";
+  version = "1.41.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbcli";
     repo = "mycli";
     tag = "v${version}";
-    hash = "sha256-s5PzWrxG2z0sOyQIyACLkG7dau+MHYLtLNLig6UfuCs=";
+    hash = "sha256-UGd+4XBFT0EmL0lO2Yu4jQxNPwX24QrrqAwc6cqa2ak=";
   };
 
   pythonRelaxDeps = [
@@ -34,9 +34,11 @@ python3Packages.buildPythonApplication rec {
       click
       configobj
       cryptography
+      llm
       paramiko
       prompt-toolkit
       pyaes
+      pycryptodomex
       pygments
       pymysql
       pyperclip
