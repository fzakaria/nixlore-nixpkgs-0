From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: mark with known Vulnerabilities
Date: Sun, 15 Nov 2026 14:03:39 +0000
Message-ID: <588608.patch.acdfa6dcd87f@nixpkgs.nixlore.dev>
In-Reply-To: <588608@nixpkgs.nixlore.dev>
References: <588608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588608/commits/acdfa6dcd87f329eabba8f56520f6e133b682778
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No listed maintainer and updates sit around for a long time.
---
 pkgs/by-name/mo/moodle/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mo/moodle/package.nix b/pkgs/by-name/mo/moodle/package.nix
index 3f3fa1fefe47..1a25fa376dfd 100644
--- a/pkgs/by-name/mo/moodle/package.nix
+++ b/pkgs/by-name/mo/moodle/package.nix
@@ -148,5 +148,8 @@ stdenv.mkDerivation rec {
     homepage = "https://moodle.org/";
     maintainers = [ ];
     platforms = lib.platforms.all;
+    knownVulnerabilities = [
+      "Moodle has no listed maintainer and updates are not applied in a reasonable timeframe."
+    ];
   };
 }
