From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.calendaring-config: add ngi team
Date: Tue, 17 Nov 2026 14:51:17 +0000
Message-ID: <589544.patch.6bcd9bffa2de@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/6bcd9bffa2de375fdc04f2419ffb1f661f3e7c11
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and also use `srv.rev` instead of `src.tag` for changelog.

See: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613431256
---
 pkgs/development/python-modules/calendaring-config/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/calendaring-config/default.nix b/pkgs/development/python-modules/calendaring-config/default.nix
index 7163d4118fde..25a685f92883 100644
--- a/pkgs/development/python-modules/calendaring-config/default.nix
+++ b/pkgs/development/python-modules/calendaring-config/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage (finalAttrs: {
         gpl3Plus
       ];
     maintainers = [ lib.maintainers.dotlambda ];
+    teams = [ lib.teams.ngi ];
   };
 })
