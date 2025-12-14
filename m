From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-external-monitor-brightness: 0.0.1-unstable-2025-11-27 -> 0.0.1-unstable-2025-12-10
Date: Sun, 14 Dec 2025 12:58:34 +0000
Message-ID: <470727.patch.367b05c5b050@nixpkgs.nixlore.dev>
In-Reply-To: <470727@nixpkgs.nixlore.dev>
References: <470727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470727/commits/367b05c5b0505eb7d6d33b110a675389da32c35f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                                             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
index 15a2e929283b..0dae2047bbd5 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-external-monitor-brightness/package.nix
@@ -11,13 +11,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-external-monitor-brightness";
-  version = "0.0.1-unstable-2025-11-27";
+  version = "0.0.1-unstable-2025-12-10";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ext-applet-external-monitor-brightness";
-    rev = "3cfba2bbe5e622f887b8236304823fda67c33b46";
-    hash = "sha256-UNfIH0Itm1fbRGfh8NdSGeOrm+H8t42yawcZmTjQLQ0=";
+    rev = "1d63ebe422428ae73fd9b7e2eafbb2649539b923";
+    hash = "sha256-ytZvjwqroIU5Sx65LPvAmHlcmKrInIyo6psCZjuHYK0=";
   };
 
   cargoHash = "sha256-ou7iukl1pHMfcJNemwLdZYYxugbJJQ53XpCYowUTj90=";
