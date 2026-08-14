From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/mediawiki: drop random extension
Date: Fri, 14 Aug 2026 20:50:17 +0000
Message-ID: <552777.patch.0ff6cbfc1965@nixpkgs.nixlore.dev>
In-Reply-To: <552777@nixpkgs.nixlore.dev>
References: <552777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552777/commits/0ff6cbfc19654f1da76c69803f52278e896754ae
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mediawiki.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/tests/mediawiki.nix b/nixos/tests/mediawiki.nix
index ed7831e6a58e..14c1efe5078b 100644
--- a/nixos/tests/mediawiki.nix
+++ b/nixos/tests/mediawiki.nix
@@ -9,10 +9,6 @@ let
       services.mediawiki.httpd.virtualHost.adminAddr = "root@example.com";
       services.mediawiki.passwordFile = pkgs.writeText "password" "correcthorsebatterystaple";
       services.mediawiki.extensions = {
-        Matomo = pkgs.fetchzip {
-          url = "https://github.com/DaSchTour/matomo-mediawiki-extension/archive/v4.0.1.tar.gz";
-          sha256 = "0g5rd3zp0avwlmqagc59cg9bbkn3r7wx7p6yr80s644mj6dlvs1b";
-        };
         ParserFunctions = null;
       };
     };
