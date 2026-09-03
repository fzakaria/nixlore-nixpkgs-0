From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solarman: 25.08.16 -> 26.01.31
Date: Thu, 03 Sep 2026 16:22:23 +0000
Message-ID: <559576.patch.bbdca8dc2d5a@nixpkgs.nixlore.dev>
In-Reply-To: <559576@nixpkgs.nixlore.dev>
References: <559576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559576/commits/bbdca8dc2d5a0dbeaccc4c3f55e45879311001bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/solarman/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solarman/package.nix b/pkgs/servers/home-assistant/custom-components/solarman/package.nix
index cc8d5d970930..cf8a710adfdd 100644
--- a/pkgs/servers/home-assistant/custom-components/solarman/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solarman/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "davidrapan";
   domain = "solarman";
-  version = "25.08.16";
+  version = "26.01.31";
 
   src = fetchFromGitHub {
     owner = "davidrapan";
     repo = "ha-solarman";
     tag = "v${version}";
-    hash = "sha256-SsUObH3g3i9xQ4JvRDcCm1Fg2giH+MN3rC3NMPYO5m0=";
+    hash = "sha256-FgxSS0PEgBoSbEFbHo2VTHT55tzkBKzfhuiniQFP4hs=";
   };
 
   dependencies = [
