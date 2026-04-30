From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox4: remove Scrumplex from maintainers
Date: Thu, 30 Apr 2026 20:59:39 +0000
Message-ID: <515183.patch.00aaa0149539@nixpkgs.nixlore.dev>
In-Reply-To: <515183@nixpkgs.nixlore.dev>
References: <515183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515183/commits/00aaa0149539660b66a65d57804efb4ffad03452
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was happy to get this working on NixOS, but as I don't actually own
any MikroTik hardware myself, I don't think it's a good idea to maintain
this.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/wi/winbox4/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index e7d222c77e2b..4c96bf397811 100644
--- a/pkgs/by-name/wi/winbox4/package.nix
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -15,7 +15,6 @@ let
     license = lib.licenses.unfree;
     mainProgram = "WinBox";
     maintainers = with lib.maintainers; [
-      Scrumplex
       yrd
       savalet
     ];
