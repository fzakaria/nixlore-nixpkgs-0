From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httrack: 3.49.6 -> 3.49.7
Date: Wed, 17 Jun 2026 05:43:30 +0000
Message-ID: <532538.patch.9a40b5d2214f@nixpkgs.nixlore.dev>
In-Reply-To: <532538@nixpkgs.nixlore.dev>
References: <532538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532538/commits/9a40b5d2214fecaacf64f97b8d864121ea0ee557
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index 909980769ba5..56959795a99b 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -8,15 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.49.6";
+  version = "3.49.7";
   pname = "httrack";
 
   src = fetchFromGitHub {
     owner = "xroche";
     repo = "httrack";
-    # 3.49.6 is not tagged, but corresponds to this rev.
-    rev = "748c35de7858ead963daf1393ad023d75b7820c2";
-    hash = "sha256-Iaeo6lB84I0amr2C8iZ+kQ6F8AXqyyARV6FiwpBshvA=";
+    tag = finalAttrs.version;
+    hash = "sha256-GTNXTFU5a/c1F6dBE8iHOq4PyTgUhXrjLEE6FsPeJbQ=";
     fetchSubmodules = true;
   };
 
