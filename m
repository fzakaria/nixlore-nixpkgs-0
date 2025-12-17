From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notesnook: add keysmashes to maintainers
Date: Wed, 17 Dec 2025 00:52:38 +0000
Message-ID: <471509.patch.0bfc79751b85@nixpkgs.nixlore.dev>
In-Reply-To: <471509@nixpkgs.nixlore.dev>
References: <471509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471509/commits/0bfc79751b8557dfa2e315a89927eff3be00f758
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b5982b60d8a6a93dc01b057037034c1dd36a757)
---
 pkgs/by-name/no/notesnook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index 68bbd0dd81ed..f9d127080c15 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -52,6 +52,7 @@ let
     maintainers = with lib.maintainers; [
       cig0
       j0lol
+      keysmashes
     ];
     platforms = [
       "x86_64-linux"
