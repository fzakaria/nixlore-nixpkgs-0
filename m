From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.pi-hole-v6: 1.20.0 -> 1.21.0
Date: Tue, 06 Oct 2026 12:31:34 +0000
Message-ID: <570861.patch.26f0faa37dd8@nixpkgs.nixlore.dev>
In-Reply-To: <570861@nixpkgs.nixlore.dev>
References: <570861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570861/commits/26f0faa37dd84c99b1d65ded1237491e8b4b69dd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bastgau/ha-pi-hole-v6/compare/v1.20.0...v1.21.0

Changelog: https://github.com/bastgau/ha-pi-hole-v6/releases/tag/v1.21.0
---
 .../home-assistant/custom-components/pi-hole-v6/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
index 4847053be448..40ffdfd01e20 100644
--- a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bastgau";
   domain = "pi_hole_v6";
-  version = "1.20.0";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-pi-hole-v6";
     tag = "v${version}";
-    hash = "sha256-4bQp27htsGHhXzqPagtlTxoLFYZLRPIbYx1//8KmSzY=";
+    hash = "sha256-+86/jVyQwvLXGo2tUfT/DlI659HDOn0CTGp2HFUsRjQ=";
   };
 
   # has no tests
