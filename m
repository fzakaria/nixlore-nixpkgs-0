From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.tankerkoenig-card: 1.9.5 -> 1.10.0
Date: Wed, 02 Dec 2026 22:16:27 +0000
Message-ID: <596829.patch.b627160ee0f6@nixpkgs.nixlore.dev>
In-Reply-To: <596829@nixpkgs.nixlore.dev>
References: <596829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596829/commits/b627160ee0f67021c94f53c8f3e6e31e81f211d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/tankerkoenig-card/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
index 2bd4c08199a5..61e2b6914fa1 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/tankerkoenig-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "tankerkoenig-card";
-  version = "1.9.5";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "timmaurice";
     repo = "lovelace-tankerkoenig-card";
     tag = finalAttrs.version;
-    hash = "sha256-m/SjFSgJH/1exqmwzIO2doP3mNi3cESLhyKO5RkkBbU=";
+    hash = "sha256-WCu6+ibD2/Mtw5yGUZNhadJRJgCTMLEEMY6VZkBRNY4=";
   };
 
-  npmDepsHash = "sha256-ouiQNz5Koz764Gf2Z1+LzobComnZmYQWOrIuMLhLtF4=";
+  npmDepsHash = "sha256-IdtQOGleGRhg6ww7wp85m4YclyILfjskMMOTrxqwtWs=";
 
   installPhase = ''
     runHook preInstall
