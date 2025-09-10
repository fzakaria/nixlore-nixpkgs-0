From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-gcrypt: 0.4.0 -> 0.5.0
Date: Wed, 10 Sep 2025 01:12:16 +0000
Message-ID: <441633.patch.6c63f3b5e500@nixpkgs.nixlore.dev>
In-Reply-To: <441633@nixpkgs.nixlore.dev>
References: <441633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441633/commits/6c63f3b5e500ec3ff9b223a0528e240b9bc2034f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-gcrypt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-gcrypt/package.nix b/pkgs/by-name/gu/guile-gcrypt/package.nix
index 8c461558ed55..004cf99f613e 100644
--- a/pkgs/by-name/gu/guile-gcrypt/package.nix
+++ b/pkgs/by-name/gu/guile-gcrypt/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation rec {
   pname = "guile-gcrypt";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitea {
     domain = "notabug.org";
     owner = "cwebber";
     repo = "guile-gcrypt";
     rev = "v${version}";
-    hash = "sha256-vbm31EsOJiMeTs2tu5KPXckxPcAQbi3/PGJ5EHCC5VQ=";
+    hash = "sha256-YPzOKFwKxEbu4+tW1Pu6EeALArTUEfM/bSQPth5eBX4=";
   };
 
   strictDeps = true;
