From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyhon3Packages.duet: set license
Date: Mon, 04 May 2026 10:20:00 +0000
Message-ID: <516434.patch.b710510983a0@nixpkgs.nixlore.dev>
In-Reply-To: <516434@nixpkgs.nixlore.dev>
References: <516434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516434/commits/b710510983a0c6d522676d65d34d46a9a45e066a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/google/duet/blob/main/LICENSE
---
 pkgs/development/python-modules/duet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/duet/default.nix b/pkgs/development/python-modules/duet/default.nix
index c80bce22ef2c..d177bdbf7f54 100644
--- a/pkgs/development/python-modules/duet/default.nix
+++ b/pkgs/development/python-modules/duet/default.nix
@@ -36,5 +36,6 @@ buildPythonPackage rec {
     description = "Simple future-based async library for python";
     homepage = "https://github.com/google/duet";
     maintainers = [ ];
+    license = lib.licenses.asl20;
   };
 }
