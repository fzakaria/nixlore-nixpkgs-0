From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-cherry-pick: drop duplicated pytest
Date: Fri, 10 Apr 2026 15:17:53 +0000
Message-ID: <508645.patch.9e6862eadcd4@nixpkgs.nixlore.dev>
In-Reply-To: <508645@nixpkgs.nixlore.dev>
References: <508645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508645/commits/9e6862eadcd4cd330e66fc0d28e3cbb6151dbe97
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-cherry-pick/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gh/gh-cherry-pick/package.nix b/pkgs/by-name/gh/gh-cherry-pick/package.nix
index 3067b42553fa..81935101e75c 100644
--- a/pkgs/by-name/gh/gh-cherry-pick/package.nix
+++ b/pkgs/by-name/gh/gh-cherry-pick/package.nix
@@ -27,7 +27,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
-    pytest
     pytest-cov-stub
     pytest-mock
   ];
