From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-doi: set license
Date: Mon, 04 May 2026 13:06:46 +0000
Message-ID: <516505.patch.a388f0ddbf8e@nixpkgs.nixlore.dev>
In-Reply-To: <516505@nixpkgs.nixlore.dev>
References: <516505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516505/commits/a388f0ddbf8e21fe79daad453d79e0dfd8b472a8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/papis/python-doi/blob/master/LICENSE
---
 pkgs/development/python-modules/python-doi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-doi/default.nix b/pkgs/development/python-modules/python-doi/default.nix
index ae13490a68d0..43a3e99154f6 100644
--- a/pkgs/development/python-modules/python-doi/default.nix
+++ b/pkgs/development/python-modules/python-doi/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Python library to work with Document Object Identifiers (doi)";
     homepage = "https://github.com/papis/python-doi";
     maintainers = with lib.maintainers; [ teto ];
+    license = lib.licenses.gpl3Plus;
   };
 }
