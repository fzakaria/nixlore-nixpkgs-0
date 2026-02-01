From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lima: remove kachick from maintainers
Date: Sun, 01 Feb 2026 09:58:25 +0000
Message-ID: <485885.patch.6b490009b326@nixpkgs.nixlore.dev>
In-Reply-To: <485885@nixpkgs.nixlore.dev>
References: <485885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485885/commits/6b490009b326ea88c09a69f60c0104db96758425
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9239ee9d24b4a14c7019569c56bef74fe047683)
---
 pkgs/by-name/li/lima/additional-guestagents.nix | 4 +---
 pkgs/by-name/li/lima/package.nix                | 1 -
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/lima/additional-guestagents.nix b/pkgs/by-name/li/lima/additional-guestagents.nix
index ad80a7aad745..8f95811f21ac 100644
--- a/pkgs/by-name/li/lima/additional-guestagents.nix
+++ b/pkgs/by-name/li/lima/additional-guestagents.nix
@@ -73,8 +73,6 @@ buildGoModule (finalAttrs: {
     '';
     changelog = "https://github.com/lima-vm/lima/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      kachick
-    ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/li/lima/package.nix b/pkgs/by-name/li/lima/package.nix
index f4231043c34f..219c9db2842d 100644
--- a/pkgs/by-name/li/lima/package.nix
+++ b/pkgs/by-name/li/lima/package.nix
@@ -172,7 +172,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       anhduy
-      kachick
     ];
   };
 })
