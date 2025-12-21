From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nezha: correct format of metadata
Date: Sun, 21 Dec 2025 16:18:59 +0000
Message-ID: <473000.patch.e1f155dcdcff@nixpkgs.nixlore.dev>
In-Reply-To: <473000@nixpkgs.nixlore.dev>
References: <473000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473000/commits/e1f155dcdcff98bcbc7fe649e16ab89d4431efb9
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29e8279d36bb1ea5249def6f446392d5460d0fab)
---
 pkgs/by-name/ne/nezha/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index 2e6d7b9e6c03..c6c0a25d6243 100644
--- a/pkgs/by-name/ne/nezha/package.nix
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -26,8 +26,8 @@ let
         repository = theme.meta.homepage;
         author = theme.src.owner;
         version = theme.version;
-        isofficial = false;
-        isadmin = false;
+        is_official = false;
+        is_admin = false;
       };
     in
     (formats.yaml { }).generate "frontend-templates.yaml" (
@@ -36,15 +36,15 @@ let
           mkTemplate nezha-theme-admin
           // {
             name = "OfficialAdmin";
-            isadmin = true;
-            isofficial = true;
+            is_admin = true;
+            is_official = true;
           }
         )
         (
           mkTemplate nezha-theme-user
           // {
             name = "Official";
-            isofficial = true;
+            is_official = true;
           }
         )
       ]
