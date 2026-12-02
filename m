From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-compat: 26.11.0 -> 26.11.1
Date: Wed, 02 Dec 2026 08:02:08 +0000
Message-ID: <596473.patch.27725168b931@nixpkgs.nixlore.dev>
In-Reply-To: <596473@nixpkgs.nixlore.dev>
References: <596473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596473/commits/27725168b93168f939be73fc247cd8b89311c9ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible-compat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index 65e3bbf16650..78b3c43ed71c 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "ansible-compat";
-  version = "26.11.0";
+  version = "26.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -34,7 +34,7 @@ buildPythonPackage rec {
       # export-subst prevents reproducibility
       rm $out/.git_archival.txt
     '';
-    hash = "sha256-ku9+BzEoFimh+OGsI7TBEyO9+FSoUATKnitSZXEeKlg=";
+    hash = "sha256-+4K7QiOKy4hFPlNQg2GXD/+ASqqIlKB6ktIUn0DqrwU=";
   };
 
   build-system = [
