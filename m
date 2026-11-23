From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] home-assistant-custom-lovelace-modules.windrose-card: 2.7.0 -> 2.8.1
Date: Mon, 23 Nov 2026 23:07:56 +0000
Message-ID: <592317.patch.46c4642dc383@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/46c4642dc383013b11541684fa302c4396c79b3e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aukedejong/lovelace-windrose-card/compare/v2.7.0...v2.8.1

Changelog: https://github.com/aukedejong/lovelace-windrose-card/releases/tag/v2.8.1
---
 .../custom-lovelace-modules/windrose-card/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix
index 150caa96a1b4..8bcc24d10f57 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/windrose-card/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "windrose-card";
-  version = "2.7.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "aukedejong";
     repo = "lovelace-windrose-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hnrhMCKCJRZXWVs7vW4RjHqOwvwOXmxmGqT0zzqz8cU=";
+    hash = "sha256-0g4YU6xdAUuzNygojS5As9HAvKHF5gQkdB0jUu4Qq8Y=";
   };
 
   npmDepsHash = "sha256-lqp6U4HY/oHuiJnd5b7bULmBApij003YY5Pse9d6CI4=";
