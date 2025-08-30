From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] nss_esr: 3.101.2 -> 3.112.1
Date: Sat, 30 Aug 2025 15:09:23 +0000
Message-ID: <438642.patch.b2de0f2f9c70@nixpkgs.nixlore.dev>
In-Reply-To: <438642@nixpkgs.nixlore.dev>
References: <438642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438642/commits/b2de0f2f9c7090f0dc1e973248a14189dd26f1d5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_103.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_104.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_105.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_106.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_107.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_108.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_109.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_110.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_111.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_112.rst
https://github.com/nss-dev/nss/blob/master/doc/rst/releases/nss_3_112_1.rst
---
 pkgs/development/libraries/nss/esr.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/nss/esr.nix b/pkgs/development/libraries/nss/esr.nix
index 63b10c220152..88b97a28d545 100644
--- a/pkgs/development/libraries/nss/esr.nix
+++ b/pkgs/development/libraries/nss/esr.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "3.101.2";
-  hash = "sha256-i5K47pzQYOiD4vFHBN6VeqXEdPBOM7U1oSK0qSi2M2Y=";
+  version = "3.112.1";
+  hash = "sha256-NpvE/WH+oY231uDKxXJptDojfU4rNsXySpOduWszzjQ=";
   filename = "esr.nix";
-  versionRegex = "NSS_(3)_(101)(?:_(\\d+))?_RTM";
+  versionRegex = "NSS_(3)_(112)(?:_(\\d+))?_RTM";
 }
