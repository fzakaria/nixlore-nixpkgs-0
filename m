From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] python3Packages.plac: fix license
Date: Fri, 13 Nov 2026 11:32:01 +0000
Message-ID: <587622.patch.472dbf349af1@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/472dbf349af18bcaa9f07abf4bde81279b50e888
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/plac/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plac/default.nix b/pkgs/development/python-modules/plac/default.nix
index aedf4bced87a..b9ab79bf667c 100644
--- a/pkgs/development/python-modules/plac/default.nix
+++ b/pkgs/development/python-modules/plac/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Parsing the Command Line the Easy Way";
     homepage = "https://github.com/micheles/plac";
-    license = lib.licenses.bsdOriginal;
+    license = lib.licenses.bsd2;
     maintainers = [ ];
     mainProgram = "plac_runner.py";
   };
