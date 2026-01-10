From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: remove flyfloh as maintainer from packages
Date: Sat, 10 Jan 2026 19:39:29 +0000
Message-ID: <478793.patch.b9900f0f0fd8@nixpkgs.nixlore.dev>
In-Reply-To: <478793@nixpkgs.nixlore.dev>
References: <478793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478793/commits/b9900f0f0fd8c76c639dd55708208b5efd009ca1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive as a package maintainer since 2021. Removing as maintainer from
the packages according to the maintainer guidelines.

Keeping the maintainer handle, because it is also referenced in the
marketing team in which flyfloh is still active.
---
 pkgs/development/python-modules/localzone/default.nix   | 1 -
 pkgs/development/python-modules/pymetno/default.nix     | 1 -
 pkgs/development/python-modules/python-miio/default.nix | 1 -
 pkgs/development/python-modules/rxv/default.nix         | 1 -
 4 files changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/localzone/default.nix b/pkgs/development/python-modules/localzone/default.nix
index 7bf9973cfdd9..7dc5851f836c 100644
--- a/pkgs/development/python-modules/localzone/default.nix
+++ b/pkgs/development/python-modules/localzone/default.nix
@@ -39,6 +39,5 @@ buildPythonPackage rec {
     homepage = "https://localzone.iomaestro.com";
     changelog = "https://github.com/ags-slc/localzone/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ flyfloh ];
   };
 }
diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
index 886d62c6b4f9..ed2da81a1f8c 100644
--- a/pkgs/development/python-modules/pymetno/default.nix
+++ b/pkgs/development/python-modules/pymetno/default.nix
@@ -35,6 +35,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/Danielhiversen/pyMetno/";
     changelog = "https://github.com/Danielhiversen/pyMetno/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ flyfloh ];
   };
 }
diff --git a/pkgs/development/python-modules/python-miio/default.nix b/pkgs/development/python-modules/python-miio/default.nix
index cc43decbb3bc..12b8e76d37a9 100644
--- a/pkgs/development/python-modules/python-miio/default.nix
+++ b/pkgs/development/python-modules/python-miio/default.nix
@@ -82,6 +82,5 @@ buildPythonPackage rec {
     description = "Python library for interfacing with Xiaomi smart appliances";
     homepage = "https://github.com/rytilahti/python-miio";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ flyfloh ];
   };
 }
diff --git a/pkgs/development/python-modules/rxv/default.nix b/pkgs/development/python-modules/rxv/default.nix
index dc99e198525d..da84c5561716 100644
--- a/pkgs/development/python-modules/rxv/default.nix
+++ b/pkgs/development/python-modules/rxv/default.nix
@@ -47,6 +47,5 @@ buildPythonPackage rec {
     description = "Python library for communicate with Yamaha RX-Vxxx receivers";
     homepage = "https://github.com/wuub/rxv";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ flyfloh ];
   };
 }
