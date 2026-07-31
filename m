From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] papis: add octvs as maintainer
Date: Fri, 31 Jul 2026 17:33:18 +0000
Message-ID: <547844.patch.4bf5f3856cee@nixpkgs.nixlore.dev>
In-Reply-To: <547844@nixpkgs.nixlore.dev>
References: <547844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547844/commits/4bf5f3856ceef30752485e2e2a3b6e56a4047cb5
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove teto by his request [1].

[1]: https://redirect.github.com/NixOS/nixpkgs/pull/547844#issuecomment-5152495887
---
 pkgs/development/python-modules/papis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 67274ffa93b1..4eb60b37b24d 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -149,7 +149,7 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       nico202
-      teto
+      octvs
     ];
   };
 })
