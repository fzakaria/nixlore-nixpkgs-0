From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direwolf-unstable: 1.8.1-unstable-2026-03-12 -> 1.8.1-unstable-2026-03-18
Date: Fri, 27 Mar 2026 05:04:07 +0000
Message-ID: <503954.patch.9e3da28da39f@nixpkgs.nixlore.dev>
In-Reply-To: <503954@nixpkgs.nixlore.dev>
References: <503954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503954/commits/9e3da28da39f77c64e5f363ea4b192e219ba8fc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direwolf-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/direwolf-unstable/package.nix b/pkgs/by-name/di/direwolf-unstable/package.nix
index 20bf9ba0624f..bfcc33889a8f 100644
--- a/pkgs/by-name/di/direwolf-unstable/package.nix
+++ b/pkgs/by-name/di/direwolf-unstable/package.nix
@@ -12,13 +12,13 @@
   inherit hamlibSupport gpsdSupport extraScripts;
 }).overrideAttrs
   (oldAttrs: {
-    version = "1.8.1-unstable-2026-03-12";
+    version = "1.8.1-unstable-2026-03-18";
 
     src = fetchFromGitHub {
       owner = "wb2osz";
       repo = "direwolf";
-      rev = "0663670550073c9d89917d5ac78df65e551d237a";
-      hash = "sha256-4A9595Z3to/HBW1WS1mLYQDGokmSz3ClfRDhsLxIj0E=";
+      rev = "78d6559c67b94568b2f093fc9b4d4965749387ae";
+      hash = "sha256-sSXvDTnrOHplmg86kZ+ppPD0Y6JuhHBfrXZToK8EqmY=";
     };
 
     dontVersionCheck = true;
