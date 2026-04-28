From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/42] lsr: update changelog
Date: Tue, 28 Apr 2026 22:01:12 +0000
Message-ID: <514568.patch.dfb031e0466a@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/dfb031e0466ac2caca8b1733ee301ea4dde2fa42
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
