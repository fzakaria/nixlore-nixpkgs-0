From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.etesync: use peewee_3
Date: Sun, 08 Nov 2026 13:24:52 +0000
Message-ID: <584943.patch.4f88c151dc88@nixpkgs.nixlore.dev>
In-Reply-To: <584943@nixpkgs.nixlore.dev>
References: <584943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584943/commits/4f88c151dc883c7b72076ffefd2c04ba69db20da
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/etesync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
index cc21446ceeba..5fcb16ba4085 100644
--- a/pkgs/development/python-modules/etesync/default.nix
+++ b/pkgs/development/python-modules/etesync/default.nix
@@ -10,7 +10,7 @@
   idna,
   orderedmultidict,
   packaging,
-  peewee,
+  peewee_3,
   py,
   pyasn1,
   pycparser,
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     idna
     orderedmultidict
     packaging
-    peewee
+    peewee_3
     py
     pyasn1
     pycparser
