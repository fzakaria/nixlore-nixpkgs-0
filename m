From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3packages.pydal: add meta.changelog
Date: Sat, 31 Jan 2026 00:28:29 +0000
Message-ID: <485512.patch.abcb3047a031@nixpkgs.nixlore.dev>
In-Reply-To: <485512@nixpkgs.nixlore.dev>
References: <485512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485512/commits/abcb3047a03140d80a5eb80c100b6531f1004afe
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
index dce483024e0c..4a80bb8308db 100644
--- a/pkgs/development/python-modules/pydal/default.nix
+++ b/pkgs/development/python-modules/pydal/default.nix
@@ -52,6 +52,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python Database Abstraction Layer";
     homepage = "https://github.com/web2py/pydal";
+    changelog = "https://github.com/web2py/pydal/commits/v${version}";
     license = with lib.licenses; [ bsd3 ];
     maintainers = with lib.maintainers; [ wamserma ];
   };
