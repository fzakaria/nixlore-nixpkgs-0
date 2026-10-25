From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oath-toolkit: 2.6.14 -> 2.6.15
Date: Sun, 25 Oct 2026 09:10:06 +0000
Message-ID: <578693.patch.0c9161898136@nixpkgs.nixlore.dev>
In-Reply-To: <578693@nixpkgs.nixlore.dev>
References: <578693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578693/commits/0c91618981360bcd2b5da263965b600b057bd87b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oath-toolkit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oa/oath-toolkit/package.nix b/pkgs/by-name/oa/oath-toolkit/package.nix
index 36867044e6f7..2082ffd4deb3 100644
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
