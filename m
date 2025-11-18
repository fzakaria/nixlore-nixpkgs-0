From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icingaweb2-thirdparty: 0.13.1 -> 1.1.0
Date: Tue, 18 Nov 2025 20:08:17 +0000
Message-ID: <462990.patch.a2ddf10340f8@nixpkgs.nixlore.dev>
In-Reply-To: <462990@nixpkgs.nixlore.dev>
References: <462990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462990/commits/a2ddf10340f8eaffb716b53436cf1228f6a882cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2-thirdparty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
index d0edf98497a7..dc58a33d5964 100644
--- a/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
+++ b/pkgs/by-name/ic/icingaweb2-thirdparty/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "icingaweb2-thirdparty";
-  version = "0.13.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-thirdparty";
     rev = "v${version}";
-    sha256 = "sha256-vPr6rh/X5G///rqmgIdCYKDLeZMQVNK7FoINONO7Cw8=";
+    sha256 = "sha256-B6HdeMjr6kEdh+2q8aB5u0C406OicgagRzn1kqGP0ag=";
   };
 
   installPhase = ''
