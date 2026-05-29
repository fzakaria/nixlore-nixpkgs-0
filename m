From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaws: 2.2.0 -> 2.3.1
Date: Fri, 29 May 2026 11:06:40 +0000
Message-ID: <525529.patch.7fc9ce0477e7@nixpkgs.nixlore.dev>
In-Reply-To: <525529@nixpkgs.nixlore.dev>
References: <525529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525529/commits/7fc9ce0477e71f75351c8ec114992f25e09af42d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaws/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaws/package.nix b/pkgs/by-name/ya/yaws/package.nix
index f0fd09dbaa56..1a1c9e07a9ec 100644
--- a/pkgs/by-name/ya/yaws/package.nix
+++ b/pkgs/by-name/ya/yaws/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yaws";
-  version = "2.2.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "erlyaws";
     repo = "yaws";
     rev = "yaws-${finalAttrs.version}";
-    hash = "sha256-acO8Vc8sZJl22HUml2kTxVswLEirqMbqHQdRIbkkcvs=";
+    hash = "sha256-JuQ1En9PwplW28n7H3degRFYzpqlqVzJZUCBvbl3Ev0=";
   };
 
   configureFlags = [ "--with-extrainclude=${pam}/include/security" ];
