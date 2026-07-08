From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gtfs-realtime-bindings: 2.0.0 -> 2.1.0
Date: Wed, 08 Jul 2026 13:53:27 +0000
Message-ID: <539618.patch.aa7ce95967d7@nixpkgs.nixlore.dev>
In-Reply-To: <539618@nixpkgs.nixlore.dev>
References: <539618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539618/commits/aa7ce95967d7df93525989d4b525ff1d60cd642a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gtfs-realtime-bindings/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
index 011fac611106..d28ce282cfd0 100644
--- a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
+++ b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "gtfs-realtime-bindings";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "gtfs_realtime_bindings";
     inherit version;
-    hash = "sha256-hhqdz0xA+aWVIARNhw4zawCJStVji88sSpuZiSNUO0I=";
+    hash = "sha256-FQfKOWKO6N8tOq44+e7YgdSoKqgkaTDWCLpkKNXKOlY=";
   };
 
   build-system = [ setuptools ];
