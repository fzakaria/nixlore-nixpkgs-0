From: =?utf-8?b?QWzDoW4gRi4gTXXDsW96?= <afer.mg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/fill-voids/default.nix
Date: Fri, 22 Aug 2025 17:17:38 +0000
Message-ID: <435933.patch.480c38b5aac4@nixpkgs.nixlore.dev>
In-Reply-To: <435933@nixpkgs.nixlore.dev>
References: <435933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435933/commits/480c38b5aac46b5cb6ed9cc6ab354fc53b86fd99
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/development/python-modules/fill-voids/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fill-voids/default.nix b/pkgs/development/python-modules/fill-voids/default.nix
index a79efea926d7..6b45fb223059 100644
--- a/pkgs/development/python-modules/fill-voids/default.nix
+++ b/pkgs/development/python-modules/fill-voids/default.nix
@@ -14,7 +14,7 @@ let
 in
 buildPythonPackage {
   name = "fill-voids";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
