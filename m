From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] termsonic: set pname
Date: Mon, 02 Feb 2026 11:34:50 +0000
Message-ID: <486244.patch.e844b84ff528@nixpkgs.nixlore.dev>
In-Reply-To: <486244@nixpkgs.nixlore.dev>
References: <486244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486244/commits/e844b84ff528a8dcce134fc5fd7bd20ece8ba2ee
X-GitHub-Login: shaogme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termsonic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/termsonic/package.nix b/pkgs/by-name/te/termsonic/package.nix
index ff6607ccfbaf..4ebf198eb4cc 100644
--- a/pkgs/by-name/te/termsonic/package.nix
+++ b/pkgs/by-name/te/termsonic/package.nix
@@ -6,7 +6,7 @@
   alsa-lib,
 }:
 buildGoModule {
-  name = "termsonic";
+  pname = "termsonic";
   version = "0-unstable-2025-01-07";
 
   src = fetchzip {
