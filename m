From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notesnook: add keysmashes to maintainers
Date: Sun, 16 Nov 2025 14:17:22 +0000
Message-ID: <462250.patch.0b5982b60d8a@nixpkgs.nixlore.dev>
In-Reply-To: <462250@nixpkgs.nixlore.dev>
References: <462250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462250/commits/0b5982b60d8a6a93dc01b057037034c1dd36a757
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index 6aad8f362ae6..f669ba51ab1b 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -52,6 +52,7 @@ let
     maintainers = with maintainers; [
       cig0
       j0lol
+      keysmashes
     ];
     platforms = [
       "x86_64-linux"
