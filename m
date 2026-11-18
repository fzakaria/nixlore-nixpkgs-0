From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sonos-card: 10.9.1 -> 10.10.3
Date: Wed, 18 Nov 2026 22:32:30 +0000
Message-ID: <590128.patch.57358fe51b93@nixpkgs.nixlore.dev>
In-Reply-To: <590128@nixpkgs.nixlore.dev>
References: <590128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590128/commits/57358fe51b93fe265dc054b5a3df4efe0403abc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/sonos-card/package.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index 217619359a0c..775ee93e2550 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.9.1";
+  version = "10.10.3";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-dtiEuyl+4FF/OUFL4YZ/9NLiphS/ZVd83mBUx6AP5Ak=";
+    hash = "sha256-CowekCBpX7mVsRvmkGUKcFd0SNkY8Gxa0SOcqiavnBI=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage rec {
       --replace-fail "&& bash create-dist-maxi-media-player.sh" ""
   '';
 
-  npmDepsHash = "sha256-5P1mKxpdp/lx6RnurL+KitGGmpO0gh5z5Y5jrZa3S/U=";
+  npmDepsHash = "sha256-m89DTxKRMjLtExVe+MX2BZ6VUw0Bq4kBSpcekavLp7M=";
 
   installPhase = ''
     runHook preInstall
