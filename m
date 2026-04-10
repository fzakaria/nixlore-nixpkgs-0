From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/documentation/modular-services: add snid
Date: Fri, 10 Apr 2026 10:48:14 +0000
Message-ID: <508577.patch.b36d59660286@nixpkgs.nixlore.dev>
In-Reply-To: <508577@nixpkgs.nixlore.dev>
References: <508577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508577/commits/b36d596602867efb00111e298f7c0429ad44a460
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, missed this in https://github.com/NixOS/nixpkgs/pull/507875.
---
 nixos/modules/misc/documentation/modular-services.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index adff2ba5a650..c43f95118169 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -21,6 +21,7 @@ let
     options = {
       "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
+      "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
     };
   };
 in
