From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] home-assistant-custom-components.mitsubishi: 0.4.0 -> 0.4.2
Date: Tue, 02 Dec 2025 16:59:48 +0000
Message-ID: <467204.patch.f20ce616a182@nixpkgs.nixlore.dev>
In-Reply-To: <467204@nixpkgs.nixlore.dev>
References: <467204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467204/commits/f20ce616a182bdd78285b6658fa7efbdf38f907d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymitsubishi/homeassistant-mitsubishi/compare/v0.4.0...v0.4.2

Changelog: https://github.com/pymitsubishi/homeassistant-mitsubishi/releases/tag/v0.4.2
---
 .../home-assistant/custom-components/mitsubishi/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix b/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
index 8fd8dcde5d3c..193d4fa377f9 100644
--- a/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "pymitsubishi";
   domain = "mitsubishi";
-  version = "0.4.0";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "pymitsubishi";
     repo = "homeassistant-mitsubishi";
     tag = "v${version}";
-    hash = "sha256-VEV+HOzXrxX2rsStjwXD4ZWclP2oF6zZHv0MuzL8DE4=";
+    hash = "sha256-c1KnFpRK5dH7ZGsDuJD6Awa0xhxYYZxC4zCjoRdpOns=";
   };
 
   dependencies = [
