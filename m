From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlab-plugins: 0-unstable-2025-08-15 -> stn-v7.0.3-unstable-2026-10-27
Date: Sun, 08 Nov 2026 01:07:18 +0000
Message-ID: <584779.patch.968df56bfe17@nixpkgs.nixlore.dev>
In-Reply-To: <584779@nixpkgs.nixlore.dev>
References: <584779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584779/commits/968df56bfe175b299ec892c9b3af9bda8bbaea95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newlab-plugins/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newlab-plugins/package.nix b/pkgs/by-name/ne/newlab-plugins/package.nix
index 692608b00d13..2df3e689ee56 100644
--- a/pkgs/by-name/ne/newlab-plugins/package.nix
+++ b/pkgs/by-name/ne/newlab-plugins/package.nix
@@ -41,13 +41,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "newlab-plugins";
-  version = "0-unstable-2025-08-15";
+  version = "stn-v7.0.3-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "nicolasdittlo";
     repo = "newlab-plugins";
-    rev = "9957c39cd672dd13bea0bee428ad8096f62e2d10";
-    hash = "sha256-R5268gaHX8l9lzkJ1ONng2b589rKfdf7Ium+HoK/+64=";
+    rev = "8891e5cd15badeff0bc69448132cc191a9fdbd9f";
+    hash = "sha256-WUb1+FAQyTbcOWpeZOGdpJhzSXLDqAKGC9XiRGuprjA=";
   };
 
   # Upstream only ships Projucer (.jucer) projects. This adds a CMake build
