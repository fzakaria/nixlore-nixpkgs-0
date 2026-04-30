From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winbox4: remove Scrumplex from maintainers
Date: Thu, 30 Apr 2026 21:59:00 +0000
Message-ID: <515202.patch.af77d0bdc0c3@nixpkgs.nixlore.dev>
In-Reply-To: <515202@nixpkgs.nixlore.dev>
References: <515202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515202/commits/af77d0bdc0c3b63ddeae67081c190db7be2f52ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was happy to get this working on NixOS, but as I don't actually own
any MikroTik hardware myself, I don't think it's a good idea to maintain
this.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 00aaa0149539660b66a65d57804efb4ffad03452)
---
 pkgs/by-name/wi/winbox4/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index c6a22a303e31..4167f9d03a10 100644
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
