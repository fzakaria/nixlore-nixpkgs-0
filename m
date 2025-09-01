From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exe2hex: 1.5.2-unstable-2020-04-27 -> 1.5.1
Date: Mon, 01 Sep 2025 09:16:45 +0000
Message-ID: <439120.patch.a63fc4791d04@nixpkgs.nixlore.dev>
In-Reply-To: <439120@nixpkgs.nixlore.dev>
References: <439120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439120/commits/a63fc4791d0458e3365010fab86eee997bbac966
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exe2hex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exe2hex/package.nix b/pkgs/by-name/ex/exe2hex/package.nix
index 828bdc08b647..3497be30f729 100644
--- a/pkgs/by-name/ex/exe2hex/package.nix
+++ b/pkgs/by-name/ex/exe2hex/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "exe2hex";
-  version = "1.5.2-unstable-2020-04-27";
+  version = "1.5.1";
   pyproject = false;
 
   src = fetchFromGitHub {
