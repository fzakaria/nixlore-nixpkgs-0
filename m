From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: fix typo
Date: Mon, 24 Aug 2026 04:41:26 +0000
Message-ID: <555948.patch.3a33d383e8dd@nixpkgs.nixlore.dev>
In-Reply-To: <555948@nixpkgs.nixlore.dev>
References: <555948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555948/commits/3a33d383e8dd25de888124947200b511c17adabd
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index b9722cc413a6..3a4bcb0ad0d2 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -322,7 +322,7 @@ lib.extendMkDerivation {
               getGoDirs() {
                 local -r type="$1"
 
-                # Support strucuredAttrs, they are not space seperated
+                # Support structuredAttrs, they are not space seperated
                 local -a subPackagesArray
                 concatTo subPackagesArray subPackages
 
