From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.apexcharts-card: 2.2.3 -> 2.2.4
Date: Fri, 04 Dec 2026 20:37:50 +0000
Message-ID: <597644.patch.c1281c6f0af2@nixpkgs.nixlore.dev>
In-Reply-To: <597644@nixpkgs.nixlore.dev>
References: <597644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597644/commits/c1281c6f0af24f60f09e081ed2552f3f83d5210d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/apexcharts-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
index e4f8d89c041b..5ae69f19dbf1 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "apexcharts-card";
-  version = "2.2.3";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "RomRider";
     repo = "apexcharts-card";
     rev = "v${version}";
-    hash = "sha256-r8PjZLUWnC25XsA4CI1qCX5Np2HY6kp1sWSqfXfJrPk=";
+    hash = "sha256-wsd8609e/T3Q7NgpgJSQCth8wsObxvtimUvVe8giBxs=";
   };
 
-  npmDepsHash = "sha256-w/TR+8Oo6dbSnlHKhKKVSpeDops4WoGdle6VTCyR7T4=";
+  npmDepsHash = "sha256-mdVLudInGfHXvz6NVzifGAOOA3wpOB4Czbjxsa+sEyQ=";
 
   installPhase = ''
     runHook preInstall
