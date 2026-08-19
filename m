From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] icingaweb2-thirdparty: 0.13.1 -> 1.0.1
Date: Wed, 19 Aug 2026 14:51:23 +0000
Message-ID: <554333.patch.6bd56e6df031@nixpkgs.nixlore.dev>
In-Reply-To: <554333@nixpkgs.nixlore.dev>
References: <554333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554333/commits/6bd56e6df031f8cff1a7b310369c035879dceb95
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2-thirdparty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
index d0edf98497a7..0d6276937a2e 100644
--- a/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
+++ b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "icingaweb2-thirdparty";
-  version = "0.13.1";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-thirdparty";
     rev = "v${version}";
-    sha256 = "sha256-vPr6rh/X5G///rqmgIdCYKDLeZMQVNK7FoINONO7Cw8=";
+    sha256 = "sha256-1oTJC/hWMTx4gij1nbSJAzwZQFcA/xCb9Kh2WGC8SEQ=";
   };
 
   installPhase = ''
