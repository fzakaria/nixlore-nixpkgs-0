From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.gpgme: drop
Date: Tue, 19 May 2026 17:17:10 +0000
Message-ID: <522008.patch.28ae06623aed@nixpkgs.nixlore.dev>
In-Reply-To: <522008@nixpkgs.nixlore.dev>
References: <522008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522008/commits/28ae06623aed35136df7178501569a64d433e8f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need for this alias.
---
 pkgs/kde/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 2c99165a3ccf..5ee3785b7eb5 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -57,7 +57,6 @@ let
         # THIRD PARTY
         inherit
           cmark
-          gpgme
           taglib
           wayland
           wayland-protocols
