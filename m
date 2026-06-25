From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] unrar-wrapper: use tag instead of rev
Date: Thu, 25 Jun 2026 14:15:33 +0000
Message-ID: <535288.patch.3cfd6122b297@nixpkgs.nixlore.dev>
In-Reply-To: <535288@nixpkgs.nixlore.dev>
References: <535288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535288/commits/3cfd6122b297201279c37ac82db3f9e00e7e1d6e
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-wrapper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unrar-wrapper/package.nix b/pkgs/by-name/un/unrar-wrapper/package.nix
index e72c856d4678..ddec94f3711d 100644
--- a/pkgs/by-name/un/unrar-wrapper/package.nix
+++ b/pkgs/by-name/un/unrar-wrapper/package.nix
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "unrar_wrapper";
-    rev = "unrar_wrapper-${finalAttrs.version}";
+    tag = "unrar_wrapper-${finalAttrs.version}";
     sha256 = "sha256-HjrUif8MrbtLjRQMAPZ/Y2o43rGSDj0HHY4fZQfKz5w=";
   };
 
