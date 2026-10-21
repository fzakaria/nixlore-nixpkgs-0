From: "Ben McKay" <bmckay959@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update PHP version from 8.4.26 to 8.4.27
Date: Wed, 21 Oct 2026 13:58:53 +0000
Message-ID: <576852.patch.29dffc3d17e5@nixpkgs.nixlore.dev>
In-Reply-To: <576852@nixpkgs.nixlore.dev>
References: <576852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576852/commits/29dffc3d17e504ca50b29024b46d32845a852275
X-GitHub-Login: bmckay959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-109618 and CVE-2026-109619. The PHP security team rates each CVSS 9.2 and was an emergency release.
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 223edd87419a..07257745626a 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -75,8 +75,8 @@ in
     hash = "sha256-4nnZ7JDZvKuQDRRoFuWxHT6JJLgOK6NsfX2ufXHcvy0=";
   };
   php84 = mkPhp {
-    version = "8.4.26";
-    hash = "sha256-QglpTXsPY8RaN3PgfNwrv8cSSSZaXZUbH/U+EUftxco=";
+    version = "8.4.27";
+    hash = "sha256-slMKh3xyL0sIyeF0owywi6wrfhkD7m6eMV8KqfX4LCQ=";
   };
   php85 = mkPhp {
     version = "8.5.11";
