From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-external-monitor-brightness: 0.0.1-unstable-2025-12-10 -> 0.0.1-unstable-2026-02-15
Date: Thu, 19 Feb 2026 13:14:11 +0000
Message-ID: <492091.patch.6f431062af63@nixpkgs.nixlore.dev>
In-Reply-To: <492091@nixpkgs.nixlore.dev>
References: <492091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492091/commits/6f431062af63468bac1247692f62f5650e6b3d59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                                             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
index 0dae2047bbd5..de922a239d9a 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
@@ -11,13 +11,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-external-monitor-brightness";
-  version = "0.0.1-unstable-2025-12-10";
+  version = "0.0.1-unstable-2026-02-15";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ext-applet-external-monitor-brightness";
-    rev = "1d63ebe422428ae73fd9b7e2eafbb2649539b923";
-    hash = "sha256-ytZvjwqroIU5Sx65LPvAmHlcmKrInIyo6psCZjuHYK0=";
+    rev = "f84c46dfa89c369484cc616d15485ae1bf257803";
+    hash = "sha256-uEoLhVIv25KNoDD28HIIMutxR2nv+AIapSRlz+ETGuQ=";
   };
 
   cargoHash = "sha256-ou7iukl1pHMfcJNemwLdZYYxugbJJQ53XpCYowUTj90=";
