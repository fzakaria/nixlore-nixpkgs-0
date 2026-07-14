From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.caldav: pin to pytest 9.0.x
Date: Tue, 14 Jul 2026 15:39:15 +0000
Message-ID: <541843.patch.99577502f3f1@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/99577502f3f112766e12652082a3bf7eda6b0119
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 057a14eb3a5f..72e464c69ee0 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -7,7 +7,7 @@
   icalendar-searcher,
   lxml,
   manuel,
-  pytestCheckHook,
+  pytest9_0CheckHook,
   python,
   radicale,
   recurring-ical-events,
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     proxy-py
     pyfakefs
     pytest-asyncio
-    pytestCheckHook
+    pytest9_0CheckHook
     (toPythonModule (radicale.override { python3 = python; }))
     tzlocal
     vobject
