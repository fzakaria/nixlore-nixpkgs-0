From: "Zain Kergaye" <zain@zkergaye.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] syncthing: add zainkergaye as maintainer
Date: Sat, 04 Jul 2026 14:26:21 +0000
Message-ID: <538396.patch.fd8e660555fa@nixpkgs.nixlore.dev>
In-Reply-To: <538396@nixpkgs.nixlore.dev>
References: <538396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538396/commits/fd8e660555fa6f33bc3b6afdcd876dedfc85290c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c1890a8006f3cd0346112399603eb769b866fcf)
---
 pkgs/by-name/sy/syncthing/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index de32f29866a9..307b47bdb918 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -119,6 +119,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       joko
       peterhoeg
+      zainkergaye
     ];
     mainProgram = target;
     platforms = lib.platforms.unix;
