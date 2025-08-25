From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.misoc: 0-unstable-2024-05-14 -> 0.12
Date: Mon, 25 Aug 2025 00:15:58 +0000
Message-ID: <436614.patch.5ba92b28a7de@nixpkgs.nixlore.dev>
In-Reply-To: <436614@nixpkgs.nixlore.dev>
References: <436614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436614/commits/5ba92b28a7de0902333f1a8b8620ab289711d54e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/misoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/misoc/default.nix b/pkgs/development/python-modules/misoc/default.nix
index e573760769be..578ee90f08f7 100644
--- a/pkgs/development/python-modules/misoc/default.nix
+++ b/pkgs/development/python-modules/misoc/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "misoc";
-  version = "0-unstable-2024-05-14";
+  version = "0.12";
   format = "setuptools";
 
   src = fetchFromGitHub {
