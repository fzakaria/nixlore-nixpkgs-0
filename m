From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-wtf: don't mark as broken, since it builds fine with wtforms 3.2 and 3.3
Date: Wed, 09 Dec 2026 15:25:58 +0000
Message-ID: <599876.patch.e97134b5f19a@nixpkgs.nixlore.dev>
In-Reply-To: <599876@nixpkgs.nixlore.dev>
References: <599876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599876/commits/e97134b5f19afba4780b5c0f6c64e6c69ddf30d8
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
