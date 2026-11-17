From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.icalendar-compatibility: add ngi team
Date: Tue, 17 Nov 2026 14:51:16 +0000
Message-ID: <589544.patch.70033ac08a6b@nixpkgs.nixlore.dev>
In-Reply-To: <589544@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544/commits/70033ac08a6b75f61f8752c3e4939f8ccb51aedd
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and use changelog from GitHub instead of latest.

See: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613431256
---
 .../python-modules/icalendar-compatibility/default.nix         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/icalendar-compatibility/default.nix b/pkgs/development/python-modules/icalendar-compatibility/default.nix
index 0c69d09e2ad0..4a0616c35bf8 100644
--- a/pkgs/development/python-modules/icalendar-compatibility/default.nix
+++ b/pkgs/development/python-modules/icalendar-compatibility/default.nix
@@ -48,9 +48,10 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://icalendar-compatibility.readthedocs.io/en/latest/";
-    changelog = "https://icalendar-compatibility.readthedocs.io/en/latest/changes.html";
+    changelog = "https://github.com/PyCalendar/icalendar_compatibility/blob/${src.rev}/docs/changes.rst";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ erictapen ];
+    teams = with lib.teams; [ ngi ];
   };
 
 }
