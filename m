From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rvlander
Date: Wed, 21 Oct 2026 22:04:58 +0000
Message-ID: <577051.patch.9f6208e9ea89@nixpkgs.nixlore.dev>
In-Reply-To: <577051@nixpkgs.nixlore.dev>
References: <577051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577051/commits/9f6208e9ea89ba5ae2bb7b70e20c04d824722c35
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2017, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix             | 6 ------
 pkgs/by-name/ma/matter-compiler/package.nix | 5 +----
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..ac9f125e9566 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25888,12 +25888,6 @@
     githubId = 1019641;
     name = "Rodney Lorrimar";
   };
-  rvlander = {
-    email = "rvlander@gaetanandre.eu";
-    github = "rvlander";
-    githubId = 5236428;
-    name = "Gaëtan André";
-  };
   rvnstn = {
     email = "github@rvnstn.de";
     github = "rvnstn";
diff --git a/pkgs/by-name/ma/matter-compiler/package.nix b/pkgs/by-name/ma/matter-compiler/package.nix
index 169232621efa..5941b4a73e74 100644
--- a/pkgs/by-name/ma/matter-compiler/package.nix
+++ b/pkgs/by-name/ma/matter-compiler/package.nix
@@ -18,10 +18,7 @@ bundlerApp {
     '';
     homepage = "https://github.com/apiaryio/matter_compiler/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      rvlander
-      nicknovitski
-    ];
+    maintainers = with lib.maintainers; [ nicknovitski ];
     platforms = lib.platforms.unix;
   };
 }
