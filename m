From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termsonic: set pname
Date: Mon, 02 Feb 2026 00:03:46 +0000
Message-ID: <486097.patch.e844b84ff528@nixpkgs.nixlore.dev>
In-Reply-To: <486097@nixpkgs.nixlore.dev>
References: <486097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486097/commits/e844b84ff528a8dcce134fc5fd7bd20ece8ba2ee
X-GitHub-Login: Sigmanificient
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
