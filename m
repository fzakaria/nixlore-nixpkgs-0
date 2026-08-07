From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python314Packages.typechecks: fix version date
Date: Fri, 07 Aug 2026 01:25:54 +0000
Message-ID: <550063.patch.38c566f9916a@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/38c566f9916adbc614f6effc7a041c13942b2eb5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvax/typechecks/commit/5340b4e8a2f419b3a7aa816a5b19e2e0a6ce0679 was made at 2018-02-23
---
 pkgs/development/python-modules/typechecks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typechecks/default.nix b/pkgs/development/python-modules/typechecks/default.nix
index 5899598cab52..571a5fd138c9 100644
--- a/pkgs/development/python-modules/typechecks/default.nix
+++ b/pkgs/development/python-modules/typechecks/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage {
   pname = "typechecks";
-  version = "unstable-2023-07-13";
+  version = "unstable-2018-02-23";
   format = "setuptools";
 
   src = fetchFromGitHub {
