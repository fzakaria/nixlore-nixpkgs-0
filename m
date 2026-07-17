From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linkchecker-mkdocs: fix homepage
Date: Fri, 17 Jul 2026 21:57:50 +0000
Message-ID: <543067.patch.c02f3c94375a@nixpkgs.nixlore.dev>
In-Reply-To: <543067@nixpkgs.nixlore.dev>
References: <543067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543067/commits/c02f3c94375a36710020d6faadb4aa871129eae6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs-linkcheck/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-linkcheck/default.nix b/pkgs/development/python-modules/mkdocs-linkcheck/default.nix
index 2aa962d98e85..044f2cab5de0 100644
--- a/pkgs/development/python-modules/mkdocs-linkcheck/default.nix
+++ b/pkgs/development/python-modules/mkdocs-linkcheck/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage {
       This is not a MkDocs plugin, but a companion tool that is useful to validate links in Markdown files for
       static site generators like MkDocs, Hugo or Jekyll. It can be used with any text files containing links.
     '';
-    homepage = "https://github.com/byrnereese/mkdocs-linkcheck";
+    homepage = "https://github.com/byrnereese/linkchecker-mkdocs";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ totoroot ];
   };
