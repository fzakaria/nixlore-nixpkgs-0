From: "Stas Lyakhov" <nix@lyakhovs.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chipsec: 1.13.17 -> 1.13.19
Date: Wed, 21 Jan 2026 16:39:04 +0000
Message-ID: <482343.patch.db922aa40b70@nixpkgs.nixlore.dev>
In-Reply-To: <482343@nixpkgs.nixlore.dev>
References: <482343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482343/commits/db922aa40b70388a7e5fbb7092e759cc91a0350a
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chipsec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
index d5e53541d06f..45345a756c21 100644
--- a/pkgs/by-name/ch/chipsec/package.nix
+++ b/pkgs/by-name/ch/chipsec/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "chipsec";
-  version = "1.13.17";
+  version = "1.13.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chipsec";
     repo = "chipsec";
     tag = version;
-    hash = "sha256-8QiFIk9bq/yX26jw9aOd6wtt+WDUwfLBUVD5hL30RKE=";
+    hash = "sha256-QJDoUnmZhKimgVnKCarc70b1OZAF3uIKqefuXjD7dOg=";
   };
 
   patches = [
