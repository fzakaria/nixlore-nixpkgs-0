From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] php83: 8.3.36 -> 8.3.37
Date: Thu, 19 Nov 2026 14:14:20 +0000
Message-ID: <590475.patch.30a500ef1454@nixpkgs.nixlore.dev>
In-Reply-To: <590475@nixpkgs.nixlore.dev>
References: <590475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590475/commits/30a500ef1454f45b5d8d0c041ae79cfa47254bc4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.3.37

CVE-2026-129496
CVE-2026-129289
CVE-2026-129292
CVE-2026-129291
CVE-2026-128090
CVE-2026-126714
CVE-2026-115560
CVE-2026-129481
CVE-2026-15353
CVE-2026-129506
CVE-2026-128064
CVE-2026-127960
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index ee827b531dae..71bfc9938954 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -77,8 +77,8 @@ let
 in
 {
   php83 = mkPhp {
-    version = "8.3.36";
-    hash = "sha256-RvS0XjaI7SsYGQFae1MsFbUcwFW907E/0A3f7r7tzV8=";
+    version = "8.3.37";
+    hash = "sha256-eDe0PNThjbXerCHubwCGbkd5pwXy5U+uqDyKbPVv0dg=";
   };
   php84 = mkPhp {
     version = "8.4.27";
