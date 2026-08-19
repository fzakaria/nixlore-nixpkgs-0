From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] icingaweb2-ipl: 0.17.0 -> 1.0.1
Date: Wed, 19 Aug 2026 14:51:22 +0000
Message-ID: <554333.patch.b9aca1e55d9e@nixpkgs.nixlore.dev>
In-Reply-To: <554333@nixpkgs.nixlore.dev>
References: <554333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554333/commits/b9aca1e55d9e315b05cda6a7798f5fcdeca7f873
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icingaweb2-ipl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icingaweb2-ipl/package.nix b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
index e9ce1708e08e..ae8bae1e61c5 100644
--- a/pkgs/by-name/ic/icingaweb2-ipl/package.nix
+++ b/pkgs/by-name/ic/icingaweb2-ipl/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "icingaweb2-ipl";
-  version = "0.17.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-library";
     rev = "v${version}";
-    hash = "sha256-rtaXcJGguVZrdH7y3Ex/hgb+5oC+rrkrhllYHMQr9ns=";
+    hash = "sha256-gv82/hFW0yg7bXiTCRHZ765XsViahJCyV8HU/VyyV6Q=";
   };
 
   installPhase = ''
