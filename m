From: "avycado13" <108358183+avycado13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butler: 15.30.0 -> 15.31.0
Date: Sun, 27 Sep 2026 16:22:30 +0000
Message-ID: <567547.patch.ed37f2931a7b@nixpkgs.nixlore.dev>
In-Reply-To: <567547@nixpkgs.nixlore.dev>
References: <567547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567547/commits/ed37f2931a7b987cfcf49eaa4af0fdb5afd36889
X-GitHub-Login: avycado13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
index 3d99441df643..a076d2b12827 100644
--- a/pkgs/by-name/bu/butler/package.nix
+++ b/pkgs/by-name/bu/butler/package.nix
@@ -7,20 +7,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "butler";
-  version = "15.30.0";
+  version = "15.31.0";
 
   src = fetchFromGitHub {
     owner = "itchio";
     repo = "butler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zq6ZmPNhRrp2MiDr6VElPMJGXEEkdK9ZjI0XUM0nED8=";
+    hash = "sha256-mDuuPQEhv5PxV/bZ50U4Y2otU6kAD6Zcdn0EauBaDM4=";
   };
 
   buildInputs = [ brotli ];
 
   doCheck = false; # disabled because the tests don't work in a non-FHS compliant environment.
 
-  vendorHash = "sha256-kNc3twHNWgxJEVDte4GO6da8KrUmClaFZuip1bb1fMM=";
+  vendorHash = "sha256-DV4brzXJOvlXVO9NioGSkn2l1/pKDPcHhNKYX7hWdcA=";
 
   meta = {
     description = "Command-line itch.io helper";
