From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moor: add maintainer
Date: Sat, 06 Dec 2025 07:34:41 +0000
Message-ID: <468352.patch.816f4134a26b@nixpkgs.nixlore.dev>
In-Reply-To: <468352@nixpkgs.nixlore.dev>
References: <468352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468352/commits/816f4134a26bdf06a14abe557d8a619da24d8cbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index c32b387f3913..1325af007c61 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -51,6 +51,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       foo-dogsquared
       getchoo
+      zowoq
     ];
   };
 })
