From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nezha: correct format of metadata
Date: Tue, 16 Dec 2025 16:25:27 +0000
Message-ID: <471400.patch.29e8279d36bb@nixpkgs.nixlore.dev>
In-Reply-To: <471400@nixpkgs.nixlore.dev>
References: <471400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471400/commits/29e8279d36bb1ea5249def6f446392d5460d0fab
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nezha/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
index 58fec09e2b9c..30326a39e0f0 100644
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
