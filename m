From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] figma-agent: 0.4.3 -> 0.4.4
Date: Fri, 06 Nov 2026 18:26:00 +0000
Message-ID: <584117.patch.0496fbfd96bd@nixpkgs.nixlore.dev>
In-Reply-To: <584117@nixpkgs.nixlore.dev>
References: <584117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584117/commits/0496fbfd96bdaf8b50f6de50e144c54e4ed8a542
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/figma-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
index 1145ec9e2a7c..8612ca3e55e5 100644
--- a/pkgs/by-name/fi/figma-agent/package.nix
+++ b/pkgs/by-name/fi/figma-agent/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "figma-agent";
-  version = "0.4.3";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "neetly";
     repo = "figma-agent-linux";
     tag = finalAttrs.version;
-    hash = "sha256-eP2C/u4CWdf7ABHdxapFcrmI1Un405wIHE0kpvz7y7A=";
+    hash = "sha256-E9Pn00wjvzAEubAfVx4Q9oBaUFtL6TLAVhRGONDq4LA=";
   };
 
-  cargoHash = "sha256-KmoTsriLnYvEI+yOOV9sLQ6qPRKqYRDzaYj7Kp72sP0=";
+  cargoHash = "sha256-OKDrATg8FSQZdyJNo2ns8gpfCv9/3eqZy+muPbkvJ8g=";
 
   meta = {
     description = "Figma Agent for Linux with a focus on performance";
