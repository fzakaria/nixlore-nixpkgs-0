From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryzen-monitor-ng: 2.0.5-unstable-2023-11-05 -> 0-unstable-2026-03-28
Date: Thu, 02 Apr 2026 10:09:15 +0000
Message-ID: <505973.patch.5930fe64219f@nixpkgs.nixlore.dev>
In-Reply-To: <505973@nixpkgs.nixlore.dev>
References: <505973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505973/commits/5930fe64219f09e31ca1db8be9de57b815975e1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryzen-monitor-ng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
index 7a90bf59b362..3d179324933f 100644
--- a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
+++ b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "ryzen-monitor-ng";
-  version = "2.0.5-unstable-2023-11-05";
+  version = "0-unstable-2026-03-28";
 
   # Upstream has not updated ryzen_smu header version
   # This fork corrects ryzen_smu header version and
@@ -15,8 +15,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "plasmin";
     repo = "ryzen_monitor_ng";
-    rev = "8b7854791d78de731a45ce7d30dd17983228b7b1";
-    hash = "sha256-xdYNtXCbNy3/y5OAHZEi9KgPtwr1LTtLWAZC5DDCfmE=";
+    rev = "d62a4304b2f1727de3970b81d81875133b5f8a68";
+    hash = "sha256-irX+Y3H16mNVOfh7Hi8jZ0+DbG7un7MvKaMqp+isjoo=";
     # Upstream repo contains pre-compiled binaries and object files
     # that are out of date.
     # These need to be removed before build stage.
