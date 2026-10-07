From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] home-assistant-custom-components.pi-hole-v6: 1.21.0 -> 1.22.0b0
Date: Wed, 07 Oct 2026 16:30:44 +0000
Message-ID: <571402.patch.6f8a43679696@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/6f8a43679696682281347587f6495430824bca21
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bastgau/ha-pi-hole-v6/releases/tag/v1.22.0b0
---
 .../home-assistant/custom-components/pi-hole-v6/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
index 40ffdfd01e20..395579810603 100644
--- a/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/pi-hole-v6/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bastgau";
   domain = "pi_hole_v6";
-  version = "1.21.0";
+  version = "1.22.0b0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-pi-hole-v6";
     tag = "v${version}";
-    hash = "sha256-+86/jVyQwvLXGo2tUfT/DlI659HDOn0CTGp2HFUsRjQ=";
+    hash = "sha256-CB3uGURQ7b5VmDWsvVdsrjEE/b3hunJ1ps0xP4cOncU=";
   };
 
   # has no tests
