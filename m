From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goresym: 3.4 -> 3.4.1
Date: Sun, 20 Sep 2026 01:37:21 +0000
Message-ID: <565101.patch.ef3dd82b754a@nixpkgs.nixlore.dev>
In-Reply-To: <565101@nixpkgs.nixlore.dev>
References: <565101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565101/commits/ef3dd82b754a5bdc67901fb49f0ecc72bb072abc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goresym/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goresym/package.nix b/pkgs/by-name/go/goresym/package.nix
index 87b774f099c1..6068b57fbe48 100644
--- a/pkgs/by-name/go/goresym/package.nix
+++ b/pkgs/by-name/go/goresym/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "goresym";
-  version = "3.4";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "mandiant";
     repo = "goresym";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zDa+NxoC9mAaITWEHzejJykWVnoqnlLQtzbu0vs3NoQ=";
+    hash = "sha256-NqAn1jcVZxFfYU5ns4ZTM+R34ZZY2VER0vDEhkEuFeQ=";
   };
 
   subPackages = [ "." ];
