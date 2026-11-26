From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] neutronclient: use default python3
Date: Thu, 26 Nov 2026 21:22:01 +0000
Message-ID: <593855.patch.eac11640e379@nixpkgs.nixlore.dev>
In-Reply-To: <593855@nixpkgs.nixlore.dev>
References: <593855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593855/commits/eac11640e37955d64a8327a19ea495b8a2df84f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0998c21d8fa..58703f45aeb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5849,7 +5849,7 @@ with pkgs;
   magnumclient = with python3Packages; toPythonApplication python-magnumclient;
   manilaclient = with python3Packages; toPythonApplication python-manilaclient;
   mistralclient = with python3Packages; toPythonApplication python-mistralclient;
-  neutronclient = with python313Packages; toPythonApplication python-neutronclient;
+  neutronclient = with python3Packages; toPythonApplication python-neutronclient;
   swiftclient = with python313Packages; toPythonApplication python-swiftclient;
   troveclient = with python313Packages; toPythonApplication python-troveclient;
   watcherclient = with python313Packages; toPythonApplication python-watcherclient;
