From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oath-toolkit: 2.6.14 -> 2.6.15
Date: Fri, 30 Oct 2026 17:18:03 +0000
Message-ID: <581057.patch.59eb1257224f@nixpkgs.nixlore.dev>
In-Reply-To: <581057@nixpkgs.nixlore.dev>
References: <581057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581057/commits/59eb1257224f68153980f4afcae268cbe393e14d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c91618981360bcd2b5da263965b600b057bd87b)
---
 pkgs/by-name/oa/oath-toolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oath-toolkit/package.nix b/pkgs/by-name/oa/oath-toolkit/package.nix
index 464eec895a8f..e684993ce0ce 100644
--- a/pkgs/by-name/oa/oath-toolkit/package.nix
+++ b/pkgs/by-name/oa/oath-toolkit/package.nix
@@ -14,11 +14,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "oath-toolkit";
-  version = "2.6.14";
+  version = "2.6.15";
 
   src = fetchurl {
     url = "mirror://savannah/oath-toolkit/oath-toolkit-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ix2jZXWfEkm+V6gq7G4Qf3tX3HfYE/ltwKr4FiTyiXE=";
+    hash = "sha256-itJKqf8TwO3z78JXPZDoXPi1zn6CwIBCV0wVkfnZHqo=";
   };
 
   buildInputs = [ securityDependency ];
