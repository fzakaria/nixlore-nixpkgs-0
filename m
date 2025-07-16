From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunner: 0.0.8 -> 0.0.10
Date: Wed, 16 Jul 2025 19:40:04 +0000
Message-ID: <425886.patch.20f84f1e3e60@nixpkgs.nixlore.dev>
In-Reply-To: <425886@nixpkgs.nixlore.dev>
References: <425886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425886/commits/20f84f1e3e605c8323db8e9dd423fae54a009357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stunner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stunner/package.nix b/pkgs/by-name/st/stunner/package.nix
index 4ca82acfd99b..e840f10848aa 100644
--- a/pkgs/by-name/st/stunner/package.nix
+++ b/pkgs/by-name/st/stunner/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.0.8";
+  version = "0.0.10";
 in
 buildGoModule {
   pname = "stunner";
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "jaxxstorm";
     repo = "stunner";
     tag = "v${version}";
-    hash = "sha256-jZNM58aP2hBfuAIFjSCwdBkCbDA5KDTlZV8AkoWnhD4=";
+    hash = "sha256-rwoid49YkrXU59XiC6zY6562MShomozQNV0KFPv7oMM=";
   };
 
-  vendorHash = "sha256-arWRaTqaN6Ji6MjTZdp8J7bs6NjbdY7YkueKMBdAAts=";
+  vendorHash = "sha256-tO61UBZxPBg6oFKOuMjPSb4EHZ9wPAyBsdQZb7DLdw0=";
 
   ldflags = [
     "-X=main.Version=${version}"
