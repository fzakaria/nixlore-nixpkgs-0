From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exe2hex: 1.5.2-unstable-2020-04-27 -> 1.5.1
Date: Tue, 18 Aug 2026 14:01:08 +0000
Message-ID: <553929.patch.517ae3b91f5a@nixpkgs.nixlore.dev>
In-Reply-To: <553929@nixpkgs.nixlore.dev>
References: <553929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553929/commits/517ae3b91f5a1fb1ae73175c7b62e176487eb9eb
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exe2hex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exe2hex/package.nix b/pkgs/by-name/ex/exe2hex/package.nix
index 753c4ccff5e8..6339233e83fe 100644
--- a/pkgs/by-name/ex/exe2hex/package.nix
+++ b/pkgs/by-name/ex/exe2hex/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "exe2hex";
-  version = "1.5.2-unstable-2020-04-27";
+  version = "1.5.1";
   pyproject = false;
 
   src = fetchFromGitHub {
