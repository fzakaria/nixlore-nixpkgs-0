From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 5.1.3 -> 5.3.1
Date: Sun, 15 Nov 2026 11:52:44 +0000
Message-ID: <588564.patch.d609371d8f6e@nixpkgs.nixlore.dev>
In-Reply-To: <588564@nixpkgs.nixlore.dev>
References: <588564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588564/commits/d609371d8f6e4a47d849fe26f1610b386a48e743
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moodle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moodle/package.nix b/pkgs/by-name/mo/moodle/package.nix
index c26ab39b3a31..3f3fa1fefe47 100644
--- a/pkgs/by-name/mo/moodle/package.nix
+++ b/pkgs/by-name/mo/moodle/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "5.1.3";
+  version = "5.3.1";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-7N2aPfPdZu4WXmZeetup7hL/8XdCcH+5NwTdHxvG0qk=";
+    hash = "sha256-gg7ivNiazGuR3yVbIBC7urEI8plSq3iJWnnE/qv1Qec=";
   };
 
   phpConfig = writeText "config.php" ''
