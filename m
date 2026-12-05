From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaws: 2.3.1 -> 2.4.0
Date: Sat, 05 Dec 2026 12:31:20 +0000
Message-ID: <597912.patch.346b7d4e7c6c@nixpkgs.nixlore.dev>
In-Reply-To: <597912@nixpkgs.nixlore.dev>
References: <597912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597912/commits/346b7d4e7c6c49be1dd42826fd58cd24248da323
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaws/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaws/package.nix b/pkgs/by-name/ya/yaws/package.nix
index a092370df084..d61ebeb3627a 100644
--- a/pkgs/by-name/ya/yaws/package.nix
+++ b/pkgs/by-name/ya/yaws/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yaws";
-  version = "2.3.1";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "erlyaws";
     repo = "yaws";
     rev = "yaws-${finalAttrs.version}";
-    hash = "sha256-JuQ1En9PwplW28n7H3degRFYzpqlqVzJZUCBvbl3Ev0=";
+    hash = "sha256-ib1HrJtxi006IHQPlbZiRVWDG9yHk69Azp8qOvSth4k=";
   };
 
   configureFlags = [ "--with-extrainclude=${pam}/include/security" ];
