From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tomb: use `util-linuxMinimal`
Date: Thu, 25 Sep 2025 20:23:14 +0000
Message-ID: <446148.patch.46753fc9d6ff@nixpkgs.nixlore.dev>
In-Reply-To: <446148@nixpkgs.nixlore.dev>
References: <446148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446148/commits/46753fc9d6ffde1ee338b048e2a37b293f274a87
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tomb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
index 266e19601dd2..1ebfad7df23d 100644
--- a/pkgs/by-name/to/tomb/package.nix
+++ b/pkgs/by-name/to/tomb/package.nix
@@ -17,7 +17,7 @@
   nix-update-script,
   pinentry,
   stdenvNoCC,
-  util-linux,
+  util-linuxMinimal,
   versionCheckHook,
   zsh,
 }:
@@ -37,7 +37,7 @@ let
     libargon2
     lsof
     pinentry
-    util-linux
+    util-linuxMinimal
   ];
 
 in
