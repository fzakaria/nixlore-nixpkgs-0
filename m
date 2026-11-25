From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsniff: mark as vulnerable
Date: Wed, 25 Nov 2026 07:47:12 +0000
Message-ID: <592910.patch.956a89b944d2@nixpkgs.nixlore.dev>
In-Reply-To: <592910@nixpkgs.nixlore.dev>
References: <592910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592910/commits/956a89b944d292605ca4c38e979a025e021cd94e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably best to remove it after the release.

(cherry picked from commit be477794d91b7d507696a4d240f33e415ee0acd8)
---
 pkgs/by-name/ds/dsniff/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ds/dsniff/package.nix b/pkgs/by-name/ds/dsniff/package.nix
index 09e9e286b03b..1caefa39f664 100644
--- a/pkgs/by-name/ds/dsniff/package.nix
+++ b/pkgs/by-name/ds/dsniff/package.nix
@@ -140,5 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.symphorien ];
     # bsd and solaris should work as well
     platforms = lib.platforms.linux;
+
+    knownVulnerabilities = [ "CVE-2026-134753: Out of bound write" ];
   };
 })
