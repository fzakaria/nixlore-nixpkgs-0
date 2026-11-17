From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.x-wr-timezone: add ngi team
Date: Tue, 17 Nov 2026 14:51:14 +0000
Message-ID: <589544.patch.41a5d0ef7ee0@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/41a5d0ef7ee0a95f53e97f2c7782fb8ca8ce93af
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and also use `srv.rev` instead of `src.tag` for changelog.

See: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613431256
---
 pkgs/development/python-modules/x-wr-timezone/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
index 65a9d2b507e3..030f6f37a305 100644
--- a/pkgs/development/python-modules/x-wr-timezone/default.nix
+++ b/pkgs/development/python-modules/x-wr-timezone/default.nix
@@ -53,5 +53,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/PyCalendar/x-wr-timezone";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
+    teams = with lib.teams; [ ngi ];
   };
 }
