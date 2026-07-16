From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-token: fix version scheme
Date: Thu, 16 Jul 2026 23:09:58 +0000
Message-ID: <542743.patch.e85ee3197471@nixpkgs.nixlore.dev>
In-Reply-To: <542743@nixpkgs.nixlore.dev>
References: <542743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542743/commits/e85ee3197471a1fec6b4eb92c14d6cf400738f8b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-token/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/cc-token/package.nix b/pkgs/by-name/cc/cc-token/package.nix
index 8b45cad9987c..f8b55eed206d 100644
--- a/pkgs/by-name/cc/cc-token/package.nix
+++ b/pkgs/by-name/cc/cc-token/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "cc-token";
-  version = "unstable-2025-12-04";
+  version = "1.1.2-unstable-2025-12-04";
 
   src = fetchFromGitHub {
     owner = "iota-uz";
