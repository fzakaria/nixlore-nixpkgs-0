From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.cmarkgfm: fix meta.homepage URL
Date: Tue, 09 Jun 2026 02:09:58 +0000
Message-ID: <529736.patch.0193ada771af@nixpkgs.nixlore.dev>
In-Reply-To: <529736@nixpkgs.nixlore.dev>
References: <529736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529736/commits/0193ada771af31dede385fab1aaa8a95c08191c0
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmarkgfm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cmarkgfm/default.nix b/pkgs/development/python-modules/cmarkgfm/default.nix
index e3b1b8f5e4b8..926679c699b3 100644
--- a/pkgs/development/python-modules/cmarkgfm/default.nix
+++ b/pkgs/development/python-modules/cmarkgfm/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Minimal bindings to GitHub's fork of cmark";
-    homepage = "https://github.com/jonparrott/cmarkgfm";
+    homepage = "https://github.com/theacodes/cmarkgfm";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
