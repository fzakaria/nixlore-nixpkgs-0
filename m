From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.apexcharts-card: 2.2.0 -> 2.2.3
Date: Sun, 31 Aug 2025 00:20:56 +0000
Message-ID: <438764.patch.d9491e5d145d@nixpkgs.nixlore.dev>
In-Reply-To: <438764@nixpkgs.nixlore.dev>
References: <438764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438764/commits/d9491e5d145d31c603baa4bb69c1f43e4e221745
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/apexcharts-card/package.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
index a9755df961a2..62cccba51338 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "apexcharts-card";
-  version = "2.2.0";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "RomRider";
     repo = "apexcharts-card";
     rev = "v${version}";
-    hash = "sha256-wHQmbNX96X4YT0xvLp13scD0c7MAADP4Ax47fwYRgbM=";
+    hash = "sha256-r8PjZLUWnC25XsA4CI1qCX5Np2HY6kp1sWSqfXfJrPk=";
   };
 
-  npmDepsHash = "sha256-5hCd/ksFSIOsNZfVr5aoun7qrtkIlAGvwQN1xr6AbMI=";
+  npmDepsHash = "sha256-w/TR+8Oo6dbSnlHKhKKVSpeDops4WoGdle6VTCyR7T4=";
 
   installPhase = ''
     runHook preInstall
