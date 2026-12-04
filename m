From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.sonos-card: 10.11.2 -> 10.12.0
Date: Fri, 04 Dec 2026 15:25:06 +0000
Message-ID: <597543.patch.150235c1ab6c@nixpkgs.nixlore.dev>
In-Reply-To: <597543@nixpkgs.nixlore.dev>
References: <597543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597543/commits/150235c1ab6cb0acfc579e4be210f41aafe50abf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/punxaphil/custom-sonos-card/compare/v10.11.2...v10.12.0

Changelog: https://github.com/punxaphil/custom-sonos-card/releases/tag/v10.12.0
---
 .../custom-lovelace-modules/sonos-card/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
index 15299a8284a6..75b30082c39e 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sonos-card/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "sonos-card";
-  version = "10.11.2";
+  version = "10.12.0";
 
   src = fetchFromGitHub {
     owner = "punxaphil";
     repo = "custom-sonos-card";
     tag = "v${version}";
-    hash = "sha256-0esc012/geO1aWAhzQmTrM6N+hFyjm2zv9yAY5Kin7o=";
+    hash = "sha256-uG6e0PziN3X4kSf6FuoDkaFnoCVNgVJvz+24150WWNo=";
   };
 
   postPatch = ''
