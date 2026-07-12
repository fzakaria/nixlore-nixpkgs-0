From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maubot: remove sqliteSupport
Date: Sun, 12 Jul 2026 21:15:21 +0000
Message-ID: <541202.patch.229de01b9214@nixpkgs.nixlore.dev>
In-Reply-To: <541202@nixpkgs.nixlore.dev>
References: <541202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541202/commits/229de01b92140711618fd03dbffe2fd76325d3ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maubot/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ma/maubot/package.nix b/pkgs/by-name/ma/maubot/package.nix
index c54eaac72d90..acaf6827f826 100644
--- a/pkgs/by-name/ma/maubot/package.nix
+++ b/pkgs/by-name/ma/maubot/package.nix
@@ -6,7 +6,6 @@
   runCommand,
   python3,
   encryptionSupport ? true,
-  sqliteSupport ? true,
 }:
 
 let
@@ -58,9 +57,6 @@ let
         python-olm
         pycryptodome
         unpaddedbase64
-      ]
-      ++ lib.optionals sqliteSupport [
-        sqlalchemy_1_3
       ];
 
     # used for plugin tests
