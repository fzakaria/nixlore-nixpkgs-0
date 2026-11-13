From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.garmin_connect: 3.0.22 -> 3.1.0
Date: Fri, 13 Nov 2026 01:20:20 +0000
Message-ID: <587458.patch.34248a74d5b5@nixpkgs.nixlore.dev>
In-Reply-To: <587458@nixpkgs.nixlore.dev>
References: <587458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587458/commits/34248a74d5b5a95804cc46da6071cac660c221bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/garmin_connect/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
index 5faa8e086fee..ae198dc47116 100644
--- a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "cyberjunky";
   domain = "garmin_connect";
-  version = "3.0.22";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "home-assistant-garmin_connect";
     tag = version;
-    hash = "sha256-WvjS6PvMuVhbLEEj/nd422Fw2YrtSsDz2ozjmmwyCkQ=";
+    hash = "sha256-BSlhgcADar5ZxrlCBAMa0AeJhh3OmYGsDxTa4GrwEr0=";
   };
 
   dependencies = [
