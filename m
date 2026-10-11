From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.streamingjson: remove redundant structuredAttrs
Date: Sun, 11 Oct 2026 20:57:57 +0000
Message-ID: <572961.patch.4796d38dd867@nixpkgs.nixlore.dev>
In-Reply-To: <572961@nixpkgs.nixlore.dev>
References: <572961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572961/commits/4796d38dd867c8d830c600c034b1deda24bf0728
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamingjson/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/streamingjson/default.nix b/pkgs/development/python-modules/streamingjson/default.nix
index 38a6a8b0a38d..0947b69fdbcd 100644
--- a/pkgs/development/python-modules/streamingjson/default.nix
+++ b/pkgs/development/python-modules/streamingjson/default.nix
@@ -7,7 +7,6 @@
 }:
 
 buildPythonPackage rec {
-  __structuredAttrs = true;
 
   pname = "streamingjson";
   version = "0.0.5";
