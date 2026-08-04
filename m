From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mass-queue: 0.10.2 -> 0.10.3
Date: Tue, 04 Aug 2026 12:03:29 +0000
Message-ID: <549122.patch.6672bae09865@nixpkgs.nixlore.dev>
In-Reply-To: <549122@nixpkgs.nixlore.dev>
References: <549122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549122/commits/6672bae098656652a405da989e8b53e54c4acdc3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/droans/mass_queue/compare/0.10.2...0.10.3

Changelog: https://github.com/droans/mass_queue/releases/tag/0.10.3
---
 .../home-assistant/custom-components/mass-queue/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
index 9d0c56cb1608..1f168cc16445 100644
--- a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiocache,
   fetchFromGitHub,
   buildHomeAssistantComponent,
   music-assistant-client,
@@ -8,16 +9,17 @@
 buildHomeAssistantComponent rec {
   owner = "droans";
   domain = "mass_queue";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "mass_queue";
     tag = version;
-    hash = "sha256-kr3XV/C7TGffDX8U/81UnjN7HSZnsAd+k/ALls/QALc=";
+    hash = "sha256-x64R6h66nXUdaI14W57QRMkR8Xid1oqQ6WFrdWuwR7Y=";
   };
 
   dependencies = [
+    aiocache
     music-assistant-client
   ];
 
