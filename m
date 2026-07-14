From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apg: fix version scheme
Date: Tue, 14 Jul 2026 18:34:09 +0000
Message-ID: <541905.patch.4817d0d105af@nixpkgs.nixlore.dev>
In-Reply-To: <541905@nixpkgs.nixlore.dev>
References: <541905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541905/commits/4817d0d105afdc2b8a339bd2032424fc94b67bfc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apg/package.nix b/pkgs/by-name/ap/apg/package.nix
index 6e9f75e175fe..cff5c824551c 100644
--- a/pkgs/by-name/ap/apg/package.nix
+++ b/pkgs/by-name/ap/apg/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation {
   pname = "apg";
-  version = "unstable-2015-01-29";
+  version = "2.3.0b-unstable-2015-01-29";
 
   src = fetchFromGitHub {
     owner = "wilx";
