From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qtile: remove myself from maintainence
Date: Sun, 11 Oct 2026 12:56:45 +0000
Message-ID: <572801.patch.a305af769913@nixpkgs.nixlore.dev>
In-Reply-To: <572801@nixpkgs.nixlore.dev>
References: <572801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572801/commits/a305af7699137cacf2c9721b92ca5b6111fe8698
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0441f7ff642eefeb6a57a89ef4825dfedd00e461)
---
 pkgs/development/python-modules/qtile/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index c51c2c0f5559..572b1bd90e41 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -223,7 +223,6 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       arjan-s
       sigmanificient
-      doronbehar
     ];
   };
 })
