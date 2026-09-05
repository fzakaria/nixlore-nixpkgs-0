From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wox: 2.4.2 -> 2.4.6
Date: Sat, 05 Sep 2026 06:03:42 +0000
Message-ID: <560123.patch.a955b01386d9@nixpkgs.nixlore.dev>
In-Reply-To: <560123@nixpkgs.nixlore.dev>
References: <560123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560123/commits/a955b01386d9606f0480b18d5002599a4f5ef240
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Wox-launcher/Wox/compare/v2.4.2...v2.4.6

Changelog: https://github.com/Wox-launcher/Wox/blob/refs/tags/v2.4.6/CHANGELOG.md
---
 pkgs/by-name/wo/wox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index 494fd87d79cf..83ef4bb84505 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -27,16 +27,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "wox";
-  version = "2.4.2";
+  version = "2.4.6";
 
   src = fetchFromGitHub {
     owner = "Wox-launcher";
     repo = "Wox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nlZHuJaI/MP35NY/39anPj1742SbV2jd8HKONqMqppI=";
+    hash = "sha256-VkzC+GsUAcedWFVjhWAM6LD9y3x50SRmdAkw0csWYH4=";
   };
 
-  vendorHash = "sha256-7j0H6VBNs6XEttJ1uW6nie7pTzcOG9QYemmHFRZWx60=";
+  vendorHash = "sha256-jRZY147Z7OBWrHrs1Ljh47bdROsUWUIj2O1B0MOumTw=";
 
   sourceRoot = "${finalAttrs.src.name}/wox.core";
 
