From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-wtf: don't mark as broken, since it builds fine with wtforms 3.2 and 3.3
Date: Wed, 09 Dec 2026 15:43:00 +0000
Message-ID: <599887.patch.95c4b4e67f2d@nixpkgs.nixlore.dev>
In-Reply-To: <599887@nixpkgs.nixlore.dev>
References: <599887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599887/commits/95c4b4e67f2daccad2e1a3a020f822edc79b830f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e97134b5f19afba4780b5c0f6c64e6c69ddf30d8)
---
 pkgs/development/python-modules/flask-wtf/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-wtf/default.nix b/pkgs/development/python-modules/flask-wtf/default.nix
index d6912df3ed64..b3875c6cbb67 100644
--- a/pkgs/development/python-modules/flask-wtf/default.nix
+++ b/pkgs/development/python-modules/flask-wtf/default.nix
@@ -50,6 +50,5 @@ buildPythonPackage rec {
     ];
     homepage = "https://github.com/pallets-eco/flask-wtf/";
     changelog = "https://github.com/pallets-eco/flask-wtf/releases/tag/v${version}";
-    broken = lib.versionOlder wtforms.version "3.3.0";
   };
 }
