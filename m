From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86: 8.6.0RC3 -> 8.6.0RC4
Date: Thu, 22 Oct 2026 11:22:37 +0000
Message-ID: <577290.patch.38991a250af7@nixpkgs.nixlore.dev>
In-Reply-To: <577290@nixpkgs.nixlore.dev>
References: <577290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577290/commits/38991a250af71523eae86a3c79dfdb0b25ce8eb3
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/php/php-src/blob/php-8.6.0RC4/NEWS

RC4 fixes CVE-2026-109618 and CVE-2026-109619, so drop knownVulnerabilities.
---
 pkgs/development/interpreters/php/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 601d457f62b2..ee827b531dae 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -89,14 +89,10 @@ in
     hash = "sha256-/7YO3EN87WO1E35JhNs3moERxQBJxxFRDYuVgnfvwag=";
   };
   php86 = mkPhp rec {
-    version = "8.6.0RC3";
+    version = "8.6.0RC4";
     phpSrc = fetchurl {
-      url = "https://downloads.php.net/~svpernova09/php-${version}.tar.xz";
-      hash = "sha256-Ex+Hoga92QwXjY5E6AJDrgwzPEzuhTH2PRyqms3YaWo=";
+      url = "https://downloads.php.net/~mbeccati/php-${version}.tar.xz";
+      hash = "sha256-k/II2prgWb9oY7Dh0QHmxkdaew8Ky/bAhJUKtSL1FNg=";
     };
-    knownVulnerabilities = [
-      "CVE-2026-109619"
-      "CVE-2026-109618"
-    ];
   };
 }
