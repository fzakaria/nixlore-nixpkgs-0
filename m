From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slip10: drop ecdsa from inputs
Date: Sun, 08 Feb 2026 08:51:48 +0000
Message-ID: <488253.patch.078273222e0d@nixpkgs.nixlore.dev>
In-Reply-To: <488253@nixpkgs.nixlore.dev>
References: <488253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488253/commits/078273222e0d2d9454fad3c6bf0d83ccfe0980f5
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
