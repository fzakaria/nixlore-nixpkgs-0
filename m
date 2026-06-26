From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages: remove unused argument
Date: Fri, 26 Jun 2026 20:59:28 +0000
Message-ID: <535811.patch.ec28a25106f5@nixpkgs.nixlore.dev>
In-Reply-To: <535811@nixpkgs.nixlore.dev>
References: <535811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535811/commits/ec28a25106f5299903c7bc08241c7d047b0c37b2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index e97e6d866a7d..217405da9e33 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -5,7 +5,6 @@
   fetchurl,
   qt6Packages,
   cmark,
-  gpgme,
   taglib,
   wayland-protocols,
   wayland,
