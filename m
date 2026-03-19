From: "David Isaksson" <davidisaksson93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] nordpass: Add pname and version
Date: Thu, 19 Mar 2026 19:40:11 +0000
Message-ID: <501400.patch.81403813f16a@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400/commits/81403813f16a813024c03de1050021dfcc328893
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks off `nordpass` for #485742.
---
 pkgs/by-name/no/nordpass/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index c9f4fe7db621..6a7b8edc7786 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -149,7 +149,7 @@ let
 in
 
 buildFHSEnv {
-  name = "nordpass";
+  inherit (thisPackage) pname version;
   targetPkgs = _: deps ++ [ thisPackage ];
   runScript = "nordpass";
 
