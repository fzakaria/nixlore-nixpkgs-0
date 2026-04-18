From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: mark vulnerable
Date: Sat, 18 Apr 2026 00:55:00 +0000
Message-ID: <511054.patch.79fd93f13682@nixpkgs.nixlore.dev>
In-Reply-To: <511054@nixpkgs.nixlore.dev>
References: <511054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511054/commits/79fd93f13682c684d0c2f3676f8530e28d6028c8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches don't apply cleanly and I currently lack the energy to port
them.
---
 pkgs/by-name/pr/pretalx/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index ec2a81d50c8f..c18d3a8280bc 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -45,6 +45,10 @@ let
     maintainers = with lib.maintainers; [ hexa ];
     teams = [ lib.teams.c3d2 ];
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      "https://github.com/pretalx/pretalx/security/advisories/GHSA-cjcx-jfp2-f7m2"
+      "https://github.com/pretalx/pretalx/security/advisories/GHSA-jm8c-9f3j-4378"
+    ];
   };
 
   pretix-schedule-editor = buildNpmPackage {
