From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.icalendar-searcher: add ngi team
Date: Tue, 17 Nov 2026 14:51:13 +0000
Message-ID: <589544.patch.eb9ce692bfb8@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/eb9ce692bfb8d18943c4cd28165783a205556921
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and also use `srv.rev` instead of `src.tag` for changelog.

See: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613431256
---
 pkgs/development/python-modules/icalendar-searcher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/icalendar-searcher/default.nix b/pkgs/development/python-modules/icalendar-searcher/default.nix
index 867936117b1d..6ef600f67c10 100644
--- a/pkgs/development/python-modules/icalendar-searcher/default.nix
+++ b/pkgs/development/python-modules/icalendar-searcher/default.nix
@@ -49,5 +49,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PyCalendar/icalendar-searcher";
     license = lib.licenses.agpl3Only;
     maintainers = [ lib.maintainers.dotlambda ];
+    teams = [ lib.teams.ngi ];
   };
 }
