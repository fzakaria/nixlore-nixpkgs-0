From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] semodule-utils: 3.8.1 -> 3.9
Date: Wed, 16 Jul 2025 13:14:06 +0000
Message-ID: <425785.patch.8d2bf9885d4c@nixpkgs.nixlore.dev>
In-Reply-To: <425785@nixpkgs.nixlore.dev>
References: <425785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425785/commits/8d2bf9885d4ceadd0eea915efc23153e886276d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/semodule-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/semodule-utils/package.nix b/pkgs/by-name/se/semodule-utils/package.nix
index a46ac60c370a..faa2e5dffee7 100644
--- a/pkgs/by-name/se/semodule-utils/package.nix
+++ b/pkgs/by-name/se/semodule-utils/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "semodule-utils";
-  version = "3.8.1";
+  version = "3.9";
 
   inherit (libsepol) se_url;
 
   src = fetchurl {
     url = "${se_url}/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-dwWw2wWcU6IdanfAtQ9sRn2RoOqS/4dfHJNSfNJ2I5U=";
+    sha256 = "sha256-cpvjbkcmxdCDNzJoGpSy4OSv+XPAdlBOQfhUertsVCQ=";
   };
 
   buildInputs = [ libsepol ];
