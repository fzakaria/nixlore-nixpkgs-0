From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: mark with known Vulnerabilities
Date: Sun, 15 Nov 2026 18:04:31 +0000
Message-ID: <588687.patch.ed0b3fa04cc9@nixpkgs.nixlore.dev>
In-Reply-To: <588687@nixpkgs.nixlore.dev>
References: <588687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588687/commits/ed0b3fa04cc999aac4e934c12bfaa65a974368ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No listed maintainer and updates sit around for a long time.

(cherry picked from commit acdfa6dcd87f329eabba8f56520f6e133b682778)
---
 pkgs/servers/web-apps/moodle/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 629ea81bdebd..dc45e7a6c746 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -142,5 +142,8 @@ stdenv.mkDerivation rec {
     homepage = "https://moodle.org/";
     maintainers = [ ];
     platforms = lib.platforms.all;
+    knownVulnerabilities = [
+      "Moodle has no listed maintainer and updates are not applied in a reasonable timeframe."
+    ];
   };
 }
