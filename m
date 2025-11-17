From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mycli: 1.41.1 -> 1.41.2
Date: Mon, 17 Nov 2025 06:16:01 +0000
Message-ID: <462486.patch.de3f5b944e32@nixpkgs.nixlore.dev>
In-Reply-To: <462486@nixpkgs.nixlore.dev>
References: <462486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462486/commits/de3f5b944e324bfe3055275e74490c5249a8cc53
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycli/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index 21813df060da..cd1094e64f37 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mycli";
-  version = "1.41.1";
+  version = "1.41.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dbcli";
     repo = "mycli";
     tag = "v${version}";
-    hash = "sha256-UGd+4XBFT0EmL0lO2Yu4jQxNPwX24QrrqAwc6cqa2ak=";
+    hash = "sha256-k6GgJpgjn2sFzdoPNVmsfOzAwIUiq5rSW7faLbijpnk=";
   };
 
   pythonRelaxDeps = [
@@ -37,7 +37,6 @@ python3Packages.buildPythonApplication rec {
       llm
       paramiko
       prompt-toolkit
-      pyaes
       pycryptodomex
       pygments
       pymysql
