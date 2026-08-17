From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebridge: 2.3.0 -> 2.3.1
Date: Mon, 17 Aug 2026 02:33:00 +0000
Message-ID: <553502.patch.36f1243aef27@nixpkgs.nixlore.dev>
In-Reply-To: <553502@nixpkgs.nixlore.dev>
References: <553502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553502/commits/36f1243aef27fb705309030db7b33c18cea022bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
index 52e08f565f3a..d3e95f10296e 100644
--- a/pkgs/by-name/ho/homebridge/package.nix
+++ b/pkgs/by-name/ho/homebridge/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "homebridge";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "homebridge";
     repo = "homebridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vj868PCGTuigDuxybVsgjD82ehEXQmq9tJO9ZN7FMho=";
+    hash = "sha256-5hJw+3hlEWjibd8GQZ0fTofFNWEplBg6/LkvudpbgEM=";
   };
 
-  npmDepsHash = "sha256-OEuBTBgcmFzMaH8iEWKogg4O7HXUJlWaT6iAs9n6WcQ=";
+  npmDepsHash = "sha256-csYFg6sl5AWM073Hf9tD/a4D2AHG/Wi2HXMPUC94D1I=";
 
   meta = {
     description = "Lightweight emulator of iOS HomeKit API";
