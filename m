From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.dissect-cobaltstrike: update license
Date: Thu, 22 Jan 2026 11:24:05 +0000
Message-ID: <482648.patch.1eb60e6ca4a2@nixpkgs.nixlore.dev>
In-Reply-To: <482648@nixpkgs.nixlore.dev>
References: <482648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482648/commits/1eb60e6ca4a270af6798a8b51bb5a3a4d23ebad1
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like dissect.cobaltstrike is MIT since first public commit.

https://github.com/fox-it/dissect.cobaltstrike/commits/main/LICENSE
---
 .../development/python-modules/dissect-cobaltstrike/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dissect-cobaltstrike/default.nix b/pkgs/development/python-modules/dissect-cobaltstrike/default.nix
index a414b3ffd5ab..921d8e7cac75 100644
--- a/pkgs/development/python-modules/dissect-cobaltstrike/default.nix
+++ b/pkgs/development/python-modules/dissect-cobaltstrike/default.nix
@@ -80,7 +80,7 @@ buildPythonPackage rec {
     description = "Dissect module implementing a parser for Cobalt Strike related data";
     homepage = "https://github.com/fox-it/dissect.cobaltstrike";
     changelog = "https://github.com/fox-it/dissect.cobaltstrike/releases/tag/${src.tag}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
