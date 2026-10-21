From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop jeschli
Date: Wed, 21 Oct 2026 23:16:32 +0000
Message-ID: <577103.patch.c81b5de33803@nixpkgs.nixlore.dev>
In-Reply-To: <577103@nixpkgs.nixlore.dev>
References: <577103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577103/commits/c81b5de33803b79a6d91590bc255e5f2c8992e5b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2019, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix | 6 ------
 pkgs/by-name/pe/pev/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..5c4e2d26e798 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13510,12 +13510,6 @@
     name = "Jere Vuola";
     keys = [ { fingerprint = "56C2 5B5B 2075 6352 B4B0  E17E F188 3717 47DA 5895"; } ];
   };
-  jeschli = {
-    email = "jeschli@gmail.com";
-    github = "0mbi";
-    githubId = 10786794;
-    name = "Markus Hihn";
-  };
   jess = {
     name = "Jessica";
     email = "jess+nix@jessie.cafe";
diff --git a/pkgs/by-name/pe/pev/package.nix b/pkgs/by-name/pe/pev/package.nix
index 15e8c081ed7f..98cafdebe521 100644
--- a/pkgs/by-name/pe/pev/package.nix
+++ b/pkgs/by-name/pe/pev/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     description = "Full-featured, open source, multiplatform command line toolkit to work with PE (Portable Executables) binaries";
     homepage = "https://pev.sourceforge.net/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ jeschli ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
