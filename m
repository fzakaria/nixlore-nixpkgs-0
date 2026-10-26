From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exercism: 3.5.8 -> 3.5.9
Date: Mon, 26 Oct 2026 17:15:03 +0000
Message-ID: <579304.patch.0e89b11ee82b@nixpkgs.nixlore.dev>
In-Reply-To: <579304@nixpkgs.nixlore.dev>
References: <579304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579304/commits/0e89b11ee82b0e16a0f9762d246408722a2f16ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exercism/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exercism/package.nix b/pkgs/by-name/ex/exercism/package.nix
index f8fed453f87d..2e02188c81c1 100644
--- a/pkgs/by-name/ex/exercism/package.nix
+++ b/pkgs/by-name/ex/exercism/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "exercism";
-  version = "3.5.8";
+  version = "3.5.9";
 
   src = fetchFromGitHub {
     owner = "exercism";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vYbOagP3RwqD2+x0Mvve66Xm88jeRVzHU7nsN432j6k=";
+    hash = "sha256-sXKE9FpiziRz1O5mMGhdXwqUxKwo082C7PImSorDNjA=";
   };
 
-  vendorHash = "sha256-xY3C3emqtPIKyxIN9aEkrLXhTxWNmo0EJXNZVtbtIvs=";
+  vendorHash = "sha256-XkntjTcfESKB8La/GuWRUZoB9FIcawqrVxSZQ8SYbKA=";
 
   doCheck = false;
 
