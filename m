From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-iodine: 1.2.0-unstable-2024-11-02 -> 1.2.0-unstable-2025-09-06
Date: Mon, 08 Sep 2025 00:18:16 +0000
Message-ID: <441075.patch.1978a33e11fc@nixpkgs.nixlore.dev>
In-Reply-To: <441075@nixpkgs.nixlore.dev>
References: <441075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441075/commits/1978a33e11fcbfd5ca13e56c71fc05c2d4a98d84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-iodine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-iodine/package.nix b/pkgs/by-name/ne/networkmanager-iodine/package.nix
index 53e78038bd98..423a68a9392b 100644
--- a/pkgs/by-name/ne/networkmanager-iodine/package.nix
+++ b/pkgs/by-name/ne/networkmanager-iodine/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation {
   pname = "NetworkManager-iodine${lib.optionalString withGnome "-gnome"}";
-  version = "1.2.0-unstable-2024-11-02";
+  version = "1.2.0-unstable-2025-09-06";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "network-manager-iodine";
-    rev = "dd633f80913ae637d6f496bae1b7bac8c297860c";
-    sha256 = "sAndI8jjCcRENDGz4V3AKswybzC8PDzYPaEN1mLcti8=";
+    rev = "2a630d5c492521378160882864eb88277f6315cb";
+    sha256 = "vSvvJVWtV+BHM3rDtgUWYlIOfhP80J3uDHPMwd0vvbM=";
   };
 
   patches = [
