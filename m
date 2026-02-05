From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] seriesoftubes: 5.12.0 -> 5.13.1
Date: Thu, 05 Feb 2026 16:51:48 +0000
Message-ID: <487343.patch.01189a2c4597@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/01189a2c4597d60a88bc19b23d9a381862dcdd8a
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fjaeckel/seriesoftubes/compare/v5.12.0...v5.13.1

Changelog: https://github.com/fjaeckel/seriesoftubes/releases/tag/v5.13.1
---
 pkgs/by-name/se/seriesoftubes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/seriesoftubes/package.nix b/pkgs/by-name/se/seriesoftubes/package.nix
index 671ebb34893a..032ebdc0d8ed 100644
--- a/pkgs/by-name/se/seriesoftubes/package.nix
+++ b/pkgs/by-name/se/seriesoftubes/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "seriesoftubes";
-  version = "5.12.0";
+  version = "5.13.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fjaeckel";
     repo = "seriesoftubes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ctML5DaNRxJVlw5I1ZsVxb2f7OWmast0rCUZgLZEZIo=";
+    hash = "sha256-Cj8LbST00q7nNE5mv7nU8TaiaiRFYc28lZkQIWMXHUA=";
   };
 
-  npmDepsHash = "sha256-z5xUa5gNUNxxonw70eaCcvV+Qaqg6YroR8gCGwpEe70=";
+  npmDepsHash = "sha256-zQWwnfDi8J/7jnlQBi0Nli8V3sGAYu8XlAwP7eX0SU8=";
 
   installPhase = ''
     runHook preInstall
