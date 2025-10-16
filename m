From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfunctional: 1.5.0 -> 1.4.3
Date: Thu, 16 Oct 2025 14:26:17 +0000
Message-ID: <452620.patch.d543bb5d9167@nixpkgs.nixlore.dev>
In-Reply-To: <452620@nixpkgs.nixlore.dev>
References: <452620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452620/commits/d543bb5d91674540ba702b5d685e8694b0a625c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfunctional/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyfunctional/default.nix b/pkgs/development/python-modules/pyfunctional/default.nix
index 704870e9e14f..e3a42ca3cd59 100644
--- a/pkgs/development/python-modules/pyfunctional/default.nix
+++ b/pkgs/development/python-modules/pyfunctional/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage {
   pname = "pyfunctional";
-  version = "1.5.0";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
