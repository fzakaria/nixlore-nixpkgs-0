From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/37] home-assistant-custom-components.pi-hole-v6: 1.22.0b0 -> 1.22.0b1
Date: Fri, 16 Oct 2026 21:02:10 +0000
Message-ID: <574983.patch.fb3a433a68e5@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/fb3a433a68e5db3e739364c44c3a129b001498d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bastgau/ha-pi-hole-v6/compare/v1.22.0b0...v1.22.0b1

Changelog: https://github.com/bastgau/ha-pi-hole-v6/releases/tag/v1.22.0b1
---
 .../home-assistant/custom-components/pi-hole-v6/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
index 395579810603..a2bd4cee9610 100644
--- a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bastgau";
   domain = "pi_hole_v6";
-  version = "1.22.0b0";
+  version = "1.22.0b1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-pi-hole-v6";
     tag = "v${version}";
-    hash = "sha256-CB3uGURQ7b5VmDWsvVdsrjEE/b3hunJ1ps0xP4cOncU=";
+    hash = "sha256-vSq4agvFZ5xUVHNdFkzubl0/J/OsYXKMLArnQgYLqlg=";
   };
 
   # has no tests
