From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 5.1.3 -> 5.1.9
Date: Sun, 15 Nov 2026 12:59:26 +0000
Message-ID: <588587.patch.e4653c394322@nixpkgs.nixlore.dev>
In-Reply-To: <588587@nixpkgs.nixlore.dev>
References: <588587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588587/commits/e4653c394322bd0782b1ac75b4d9d4c7147514bc
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable got a bump to the most recent release
---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 15ea3fc38f93..629ea81bdebd 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "5.1.3";
+  version = "5.1.9";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-7N2aPfPdZu4WXmZeetup7hL/8XdCcH+5NwTdHxvG0qk=";
+    hash = "sha256-zJlT3QDvmYvdsuOeGe0SqEgYg/bolEdQZRVCoS1byz4=";
   };
 
   phpConfig = writeText "config.php" ''
