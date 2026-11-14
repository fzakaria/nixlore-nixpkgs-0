From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.etesync: mark broken
Date: Sat, 14 Nov 2026 21:05:59 +0000
Message-ID: <588347.patch.68f17e0df7f0@nixpkgs.nixlore.dev>
In-Reply-To: <588347@nixpkgs.nixlore.dev>
References: <588347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588347/commits/68f17e0df7f0345e715ff4ad43e27124ad57c3fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/etesync/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/etesync/default.nix b/pkgs/development/python-modules/etesync/default.nix
index cc21446ceeba..86bf22622bb7 100644
--- a/pkgs/development/python-modules/etesync/default.nix
+++ b/pkgs/development/python-modules/etesync/default.nix
@@ -64,6 +64,7 @@ buildPythonPackage rec {
   '';
 
   meta = {
+    broken = lib.versionAtLeast peewee.version "4";
     homepage = "https://www.etesync.com/";
     description = "Python API to interact with an EteSync server";
     license = lib.licenses.lgpl3;
