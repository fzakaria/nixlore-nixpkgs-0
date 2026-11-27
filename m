From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sankey-chart: 6.4.5 -> 6.5.0
Date: Fri, 27 Nov 2026 18:29:07 +0000
Message-ID: <594298.patch.2c38e046642b@nixpkgs.nixlore.dev>
In-Reply-To: <594298@nixpkgs.nixlore.dev>
References: <594298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594298/commits/2c38e046642baac28465c3794843dc3bbea7cbce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/sankey-chart/package.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix
index 74d5c3d1a87f..33888b423ee0 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "sankey-chart";
-  version = "6.4.5";
+  version = "6.5.0";
 
   src = fetchFromGitHub {
     owner = "MindFreeze";
     repo = "ha-sankey-chart";
     rev = "v${version}";
-    hash = "sha256-vo649opH7S0SyK2sjL75u35VEi+KvsN+moMRcJ/IAWI=";
+    hash = "sha256-lA7FRzfyaIcVDKDAWU1X3Hts4P8Zgoh0WjC53axAnak=";
   };
 
-  npmDepsHash = "sha256-78op+FOvbF5O/MZk9XP0DFHhSWCWQCj9f/WqMk1qGPw=";
+  npmDepsHash = "sha256-z5R5WsdpcA1Bc9XSJHXGNIAjitN1X5nOg6Ak2JRHxdM=";
 
   installPhase = ''
     runHook preInstall
