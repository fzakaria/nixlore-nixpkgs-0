From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.datasets: remove redundant __structuredAttrs = true
Date: Mon, 02 Nov 2026 07:54:24 +0000
Message-ID: <582127.patch.7927a034cab9@nixpkgs.nixlore.dev>
In-Reply-To: <582127@nixpkgs.nixlore.dev>
References: <582127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582127/commits/7927a034cab9635ce21a33a905e793f9b1d5b077
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasets/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 5528e2634623..9c2b31cd9425 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage (finalAttrs: {
   pname = "datasets";
   version = "5.1.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
