From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebridge: 2.2.1 -> 2.3.0
Date: Sat, 08 Aug 2026 14:11:06 +0000
Message-ID: <550496.patch.1e7aaaddb0f2@nixpkgs.nixlore.dev>
In-Reply-To: <550496@nixpkgs.nixlore.dev>
References: <550496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550496/commits/1e7aaaddb0f2d9663c4ac8d50d21840188077325
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebridge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homebridge/package.nix b/pkgs/by-name/ho/homebridge/package.nix
index 5e8a0af4aaba..52e08f565f3a 100644
--- a/pkgs/by-name/ho/homebridge/package.nix
+++ b/pkgs/by-name/ho/homebridge/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "homebridge";
-  version = "2.2.1";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "homebridge";
     repo = "homebridge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vqs4zhhBt6Be/bzu5XX9PJxGqkvEeQjUymoFlL2adcQ=";
+    hash = "sha256-Vj868PCGTuigDuxybVsgjD82ehEXQmq9tJO9ZN7FMho=";
   };
 
-  npmDepsHash = "sha256-yswPaaTVsb/OnBi+q1Gtlz+1PLUFaMJ+2RCWB+yJZ4k=";
+  npmDepsHash = "sha256-OEuBTBgcmFzMaH8iEWKogg4O7HXUJlWaT6iAs9n6WcQ=";
 
   meta = {
     description = "Lightweight emulator of iOS HomeKit API";
