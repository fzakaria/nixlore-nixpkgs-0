From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/43] gcovr: remove superfluous pythonOlder
Date: Sun, 18 Jan 2026 14:27:43 +0000
Message-ID: <481332.patch.ae2ab037f502@nixpkgs.nixlore.dev>
In-Reply-To: <481332@nixpkgs.nixlore.dev>
References: <481332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481332/commits/ae2ab037f50254fe8bb3866889a62122b15f7964
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcovr/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
index ff3c8f6789d5..e2e0948687fa 100644
--- a/pkgs/by-name/gc/gcovr/package.nix
+++ b/pkgs/by-name/gc/gcovr/package.nix
@@ -12,8 +12,6 @@ python3Packages.buildPythonPackage (finalAttrs: {
   version = "8.4";
   pyproject = true;
 
-  disabled = python3Packages.pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "gcovr";
     repo = "gcovr";
