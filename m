From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.battery_notes: 3.9.0 -> 3.9.1
Date: Wed, 02 Dec 2026 22:12:15 +0000
Message-ID: <596827.patch.eb47567c315d@nixpkgs.nixlore.dev>
In-Reply-To: <596827@nixpkgs.nixlore.dev>
References: <596827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596827/commits/eb47567c315d411a1f5ce25f51cd1b89ca687895
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/battery_notes/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
index 80ec2d6b7553..49d37dc38e81 100644
--- a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "andrew-codechimp";
   domain = "battery_notes";
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "HA-Battery-Notes";
     tag = version;
-    hash = "sha256-nGcTCMmigtorlHPW3aaRWdnWiuxyAJhfUqjm6GH/P/0=";
+    hash = "sha256-ORQrJNeYQPQMF03nsmVxXwAT3TMn/DMDMcam3m/oM8w=";
   };
 
   # has no tests
