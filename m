From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.slip10: drop ecdsa from inputs
Date: Mon, 09 Feb 2026 10:42:06 +0000
Message-ID: <488690.patch.e84208280140@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/e84208280140e5879816e8400c0f78eb07492def
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 078273222e0d2d9454fad3c6bf0d83ccfe0980f5)
---
 pkgs/development/python-modules/slip10/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/slip10/default.nix b/pkgs/development/python-modules/slip10/default.nix
index 556919bfc9fb..dad9b34b25fe 100644
--- a/pkgs/development/python-modules/slip10/default.nix
+++ b/pkgs/development/python-modules/slip10/default.nix
@@ -5,7 +5,6 @@
   poetry-core,
   base58,
   cryptography,
-  ecdsa,
 }:
 
 buildPythonPackage rec {
