From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] nzbhydra2: 9.1.1 -> 9.3.4
Date: Sun, 06 Dec 2026 17:28:35 +0000
Message-ID: <598381.patch.30ed24907343@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/30ed249073439b865919d81146206837d64e9cd7
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbhydra2/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index a5d6ea163d67..d7789985a46f 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -13,13 +13,13 @@
 }:
 
 let
-  version = "9.1.1";
+  version = "9.3.4";
 
   src = fetchFromGitHub {
     owner = "theotherp";
     repo = "nzbhydra2";
     tag = "v${version}";
-    hash = "sha256-z1qyT6B//skWFGKysvOauZcFAJyul6ouAL2uwSANFqk=";
+    hash = "sha256-nI0EEp67fpxDfCWksS4bAmhcwaFJLR9RAREvg6iosmU=";
   };
 
   # Skip some plugins not required for NixOS packaging to reduce required dependencies.
@@ -54,7 +54,7 @@ let
 
     nodejs = nodejs_26;
 
-    npmDepsHash = "sha256-WwjJ6hDfl/aQWQ4yQNB+H6hD78k5iKuGB/rdqx7PQxk=";
+    npmDepsHash = "sha256-qG6LMORc2Gr9sxOR4zdnxDnNX10RIW3xukF8V42y71g=";
 
     installPhase = ''
       runHook preInstall
@@ -75,7 +75,7 @@ maven.buildMavenPackage {
   pname = "nzbhydra2";
   inherit version src;
 
-  mvnHash = "sha256-RkNKiwto4y+B8SXOnrbmK2lL85X+o2wwhU3WvAsu65s=";
+  mvnHash = "sha256-GJD2qKvsPLh2PszoU5MiGVy2N6buFRInAymSgw3LSEw=";
 
   # The fetch runs core's tests too, and WebConfigurationTest needs the UI bundle on the classpath.
   mvnFetchExtraArgs.preBuild = ''
