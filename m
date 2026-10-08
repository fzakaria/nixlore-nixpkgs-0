From: "Peter Hansson" <peter.hansson17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] updatecli: add lunkentuss as a maintainer
Date: Thu, 08 Oct 2026 20:17:58 +0000
Message-ID: <571857.patch.08ab7bfab470@nixpkgs.nixlore.dev>
In-Reply-To: <571857@nixpkgs.nixlore.dev>
References: <571857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571857/commits/08ab7bfab470fccb62950efab7a5dd445875c88d
X-GitHub-Login: Lunkentuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/updatecli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
index 6f3f587ff2ea..b8d4518f4894 100644
--- a/pkgs/by-name/up/updatecli/package.nix
+++ b/pkgs/by-name/up/updatecli/package.nix
@@ -69,6 +69,7 @@ buildGoLatestModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       croissong
       lpostula
+      lunkentuss
     ];
   };
 })
