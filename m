From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] watcherclient: use default python3
Date: Thu, 26 Nov 2026 21:22:04 +0000
Message-ID: <593855.patch.1c77760fb9b4@nixpkgs.nixlore.dev>
In-Reply-To: <593855@nixpkgs.nixlore.dev>
References: <593855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593855/commits/1c77760fb9b40a9c5b2f93ceeeb7c02f779fc495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 88c535380f65..d6ccfcc6f319 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5852,7 +5852,7 @@ with pkgs;
   neutronclient = with python3Packages; toPythonApplication python-neutronclient;
   swiftclient = with python3Packages; toPythonApplication python-swiftclient;
   troveclient = with python3Packages; toPythonApplication python-troveclient;
-  watcherclient = with python313Packages; toPythonApplication python-watcherclient;
+  watcherclient = with python3Packages; toPythonApplication python-watcherclient;
   zunclient = with python313Packages; toPythonApplication python-zunclient;
 
   inherit (callPackages ../by-name/li/libressl { })
