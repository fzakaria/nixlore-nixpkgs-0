From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpfshell: 0.9.3-unstable-2025-01-09 -> 0.9.2
Date: Mon, 15 Sep 2025 17:18:59 +0000
Message-ID: <443214.patch.6bd51d590386@nixpkgs.nixlore.dev>
In-Reply-To: <443214@nixpkgs.nixlore.dev>
References: <443214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443214/commits/6bd51d59038620fd4c49a7d2fee29a39b2c14147
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpfshell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpfshell/package.nix b/pkgs/by-name/mp/mpfshell/package.nix
index 25f23bddd6bc..d9b46fc8d890 100644
--- a/pkgs/by-name/mp/mpfshell/package.nix
+++ b/pkgs/by-name/mp/mpfshell/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonPackage {
   pname = "mpfshell";
-  version = "0.9.3-unstable-2025-01-09";
+  version = "0.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
