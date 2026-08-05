From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] home-assistant-custom-components.battery_notes: 3.5.1 -> 3.5.2
Date: Wed, 05 Aug 2026 17:38:18 +0000
Message-ID: <549606.patch.1a756518c01e@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/1a756518c01e87bc05dbf6c133877c633452b89a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andrew-codechimp/HA-Battery-Notes/compare/3.5.1...3.5.2

Changelog: https://github.com/andrew-codechimp/HA-Battery-Notes/releases/tag/3.5.2
---
 .../custom-components/battery_notes/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
index 039a07190c98..d34e130b33c4 100644
--- a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "andrew-codechimp";
   domain = "battery_notes";
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "HA-Battery-Notes";
     tag = version;
-    hash = "sha256-AgGP/4MhoLXInSMCWUYyXfEd2eg6opf84qLqr9YP1RM=";
+    hash = "sha256-B56xWSvcCMWXqH54uC/1GEcaYVsR3i8JpJZlwZpz9wI=";
   };
 
   # has no tests
