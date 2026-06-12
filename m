From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.matplotlib: add doronbehar to maintainers
Date: Fri, 12 Jun 2026 08:38:06 +0000
Message-ID: <530985.patch.c6bebdf2efef@nixpkgs.nixlore.dev>
In-Reply-To: <530985@nixpkgs.nixlore.dev>
References: <530985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530985/commits/c6bebdf2efefdd9ce086de61d352fc674f3933a3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 2311afef7a39..969219e1b5e7 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -206,6 +206,7 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [
       veprbl
+      doronbehar
     ];
   };
 }
