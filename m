From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] lsr: update changelog
Date: Wed, 29 Apr 2026 23:57:41 +0000
Message-ID: <514904.patch.9fa630788e7e@nixpkgs.nixlore.dev>
In-Reply-To: <514904@nixpkgs.nixlore.dev>
References: <514904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514904/commits/9fa630788e7eee54333eb399bc30ec699aacb862
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lsr/package.nix b/pkgs/by-name/ls/lsr/package.nix
index a2f56978f956..15eb7a60e99e 100644
--- a/pkgs/by-name/ls/lsr/package.nix
+++ b/pkgs/by-name/ls/lsr/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://tangled.sh/@rockorager.dev/lsr";
     description = "ls but with io_uring";
-    changelog = "https://tangled.sh/@rockorager.dev/lsr/tags";
+    changelog = "https://tangled.org/rockorager.dev/lsr/tags";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ddogfoodd ];
     platforms = lib.platforms.linux;
