From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyjournal: 0.8.7 -> 0.8.8
Date: Sat, 05 Dec 2026 20:24:30 +0000
Message-ID: <598092.patch.5b58ef3905e9@nixpkgs.nixlore.dev>
In-Reply-To: <598092@nixpkgs.nixlore.dev>
References: <598092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598092/commits/5b58ef3905e9dcb846d0428dc87b477000f67a52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyjournal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazyjournal/package.nix b/pkgs/by-name/la/lazyjournal/package.nix
index 811212433217..d135b28565fa 100644
--- a/pkgs/by-name/la/lazyjournal/package.nix
+++ b/pkgs/by-name/la/lazyjournal/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "0.8.7";
+  version = "0.8.8";
 in
 buildGoModule {
   pname = "lazyjournal";
@@ -15,7 +15,7 @@ buildGoModule {
     owner = "Lifailon";
     repo = "lazyjournal";
     tag = version;
-    hash = "sha256-+0EBWikgyC8cWMpJplqtXmKy+UzLqJnydnr7SjNYR04=";
+    hash = "sha256-WWBOfBV+pFnqn4Q/RxcuHbZS7KIiNo+Pz71fW54m1Dc=";
   };
 
   vendorHash = "sha256-aZc8UVxOcQnHJbCooAVv5x97joTWrddBFX7zY4x+ilo=";
