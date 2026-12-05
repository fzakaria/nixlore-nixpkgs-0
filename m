From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gtfs-station-stop: 0.11.8 -> 0.11.9
Date: Sat, 05 Dec 2026 01:57:18 +0000
Message-ID: <597758.patch.ccdf2d95ac23@nixpkgs.nixlore.dev>
In-Reply-To: <597758@nixpkgs.nixlore.dev>
References: <597758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597758/commits/ccdf2d95ac238ab15d097e8bfbb4076bd1f78f84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gtfs-station-stop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gtfs-station-stop/default.nix b/pkgs/development/python-modules/gtfs-station-stop/default.nix
index efbc91fa07e6..28122425bac5 100644
--- a/pkgs/development/python-modules/gtfs-station-stop/default.nix
+++ b/pkgs/development/python-modules/gtfs-station-stop/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gtfs-station-stop";
-  version = "0.11.8";
+  version = "0.11.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "gtfs-station-stop";
     tag = finalAttrs.version;
-    hash = "sha256-LAciJDrsFs3CbV7iSP+hG4ZZgkLOOJNSbZMJ3ejfzSs=";
+    hash = "sha256-wuviPhYFWw1O8mNRXVtr0VfBpoPmSurWaKVK9ELmabs=";
   };
 
   build-system = [ hatchling ];
