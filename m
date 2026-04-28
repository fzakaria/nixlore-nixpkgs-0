From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] python3Packages.plover_4: add ShamrockLee to maintainers
Date: Tue, 28 Apr 2026 16:37:26 +0000
Message-ID: <514463.patch.bed8efdf7fa1@nixpkgs.nixlore.dev>
In-Reply-To: <514463@nixpkgs.nixlore.dev>
References: <514463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514463/commits/bed8efdf7fa125c19020baa253cecd7370aa0979
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15655c9b0d97245be3a8dbcc3863ea584830f783)
---
 pkgs/development/python-modules/plover/4.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/plover/4.nix b/pkgs/development/python-modules/plover/4.nix
index ee32e2f50da1..bda985cb0122 100644
--- a/pkgs/development/python-modules/plover/4.nix
+++ b/pkgs/development/python-modules/plover/4.nix
@@ -86,6 +86,7 @@ buildPythonPackage (finalAttrs: {
       twey
       kovirobi
       pandapip1
+      ShamrockLee
     ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
