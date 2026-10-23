From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memcached-exporter: 0.17.0 -> 0.18.0
Date: Fri, 23 Oct 2026 02:15:09 +0000
Message-ID: <577626.patch.1a220cbaf942@nixpkgs.nixlore.dev>
In-Reply-To: <577626@nixpkgs.nixlore.dev>
References: <577626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577626/commits/1a220cbaf9423768fca8065cc179f31de859fd55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memcached-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/memcached-exporter/package.nix b/pkgs/by-name/me/memcached-exporter/package.nix
index e5962085a504..3edd2b1ee8f8 100644
--- a/pkgs/by-name/me/memcached-exporter/package.nix
+++ b/pkgs/by-name/me/memcached-exporter/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "memcached-exporter";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "prometheus";
     repo = "memcached_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VTEkRibS6jtLqHhUDZFDeaPf438fuemfBMzOj3iRBWw=";
+    hash = "sha256-mOkDi1CWNAvVXZhk/HHeIF4Uq0ieafx5WNp4ZhJ7TUc=";
   };
 
-  vendorHash = "sha256-LdkE6seovYH1Srkn2mCR3VJugoCHz3fZJJuhKKdtGVo=";
+  vendorHash = "sha256-bQNFKGIodcG/zOLYOB891XNm89Y1mjDjGwab8GYf6Bc=";
 
   # Tests touch the network
   doCheck = false;
