From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livebook: 0.19.8 -> 0.19.9
Date: Thu, 06 Aug 2026 06:30:36 +0000
Message-ID: <549765.patch.796d30c05e03@nixpkgs.nixlore.dev>
In-Reply-To: <549765@nixpkgs.nixlore.dev>
References: <549765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549765/commits/796d30c05e03e1a13efeb453af71c83e60fafa7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 602b4a689e6a6c2c2da3ead52f95495f548a85cc)
---
 pkgs/development/beam-modules/livebook/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
index ec77a1344c3f..5ac3dcfbbd76 100644
--- a/pkgs/development/beam-modules/livebook/default.nix
+++ b/pkgs/development/beam-modules/livebook/default.nix
@@ -15,7 +15,7 @@
 
 beamPackages.mixRelease rec {
   pname = "livebook";
-  version = "0.19.8";
+  version = "0.19.9";
 
   inherit (beamPackages) elixir;
 
@@ -31,7 +31,7 @@ beamPackages.mixRelease rec {
     owner = "livebook-dev";
     repo = "livebook";
     tag = "v${version}";
-    hash = "sha256-cIFnGUJ8yRnEBL9eu4Jpg1sMlTV1t/ybhHusLSFdZEY=";
+    hash = "sha256-VpYxsbfQl5sS4G1iqD/gkEohqlwiFi/Wyj8kiG0Pc4I=";
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
