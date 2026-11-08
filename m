From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/59] beangrep: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:11 +0000
Message-ID: <584769.patch.7f39535b1583@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/7f39535b158388fcac1d32f6692009ba86bd5131
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beangrep/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/be/beangrep/package.nix b/pkgs/by-name/be/beangrep/package.nix
index 98d25ebf1217..8ef9b5c36abf 100644
--- a/pkgs/by-name/be/beangrep/package.nix
+++ b/pkgs/by-name/be/beangrep/package.nix
@@ -10,7 +10,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pname = "beangrep";
   version = "0.7.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "zacchiro";
