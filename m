From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calamares-nixos: set pname
Date: Thu, 22 Jan 2026 07:20:32 +0000
Message-ID: <482565.patch.c87036564c25@nixpkgs.nixlore.dev>
In-Reply-To: <482565@nixpkgs.nixlore.dev>
References: <482565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482565/commits/c87036564c25125780e2c59e31822ee44dca1474
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calamares-nixos/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos/package.nix b/pkgs/by-name/ca/calamares-nixos/package.nix
index fdf2363a7807..bde11446a0e0 100644
--- a/pkgs/by-name/ca/calamares-nixos/package.nix
+++ b/pkgs/by-name/ca/calamares-nixos/package.nix
@@ -7,7 +7,7 @@
 }:
 runCommand "calamares-wrapped"
   {
-    inherit (calamares) version meta;
+    inherit (calamares) pname version meta;
 
     nativeBuildInputs = [ makeWrapper ];
   }
