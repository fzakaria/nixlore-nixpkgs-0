From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] parquet-tools: relax pandas
Date: Sat, 25 Jul 2026 17:18:08 +0000
Message-ID: <545690.patch.26e942d7f22f@nixpkgs.nixlore.dev>
In-Reply-To: <545690@nixpkgs.nixlore.dev>
References: <545690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545690/commits/26e942d7f22f67d4e2cc89e89bbc7f87d691d540
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parquet-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parquet-tools/package.nix b/pkgs/by-name/pa/parquet-tools/package.nix
index dcf7d56461c1..b5d616a7f85e 100644
--- a/pkgs/by-name/pa/parquet-tools/package.nix
+++ b/pkgs/by-name/pa/parquet-tools/package.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   pythonRelaxDeps = [
-    "halo"
+    "pandas"
     "tabulate"
     "thrift"
   ];
