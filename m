From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop svsdep
Date: Wed, 21 Oct 2026 22:35:24 +0000
Message-ID: <577079.patch.a1638a0bcee2@nixpkgs.nixlore.dev>
In-Reply-To: <577079@nixpkgs.nixlore.dev>
References: <577079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577079/commits/a1638a0bcee2d98f4afbb24547391e08c656b212
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                | 6 ------
 pkgs/by-name/ke/keepass-keepassrpc/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..4535d07871a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28586,12 +28586,6 @@
     githubId = 850665;
     name = "Shaw Vrana";
   };
-  svsdep = {
-    email = "svsdep@gmail.com";
-    github = "svsdep";
-    githubId = 36695359;
-    name = "Vasyl Solovei";
-  };
   swaggeroo = {
     email = "swaggerooo@pm.me";
     github = "swaggeroo";
diff --git a/pkgs/by-name/ke/keepass-keepassrpc/package.nix b/pkgs/by-name/ke/keepass-keepassrpc/package.nix
index 6c2a56e7d474..88bc21aadcc0 100644
--- a/pkgs/by-name/ke/keepass-keepassrpc/package.nix
+++ b/pkgs/by-name/ke/keepass-keepassrpc/package.nix
@@ -21,10 +21,7 @@ let
       homepage = "https://github.com/kee-org/keepassrpc";
       platforms = [ "x86_64-linux" ];
       license = lib.licenses.gpl2;
-      maintainers = with lib.maintainers; [
-        svsdep
-        mgregoire
-      ];
+      maintainers = with lib.maintainers; [ mgregoire ];
     };
 
     dontUnpack = true;
