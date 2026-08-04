From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gtfs-realtime-bindings: 2.1.0 -> 3.0.0
Date: Tue, 04 Aug 2026 18:47:38 +0000
Message-ID: <549247.patch.065a4fb0be20@nixpkgs.nixlore.dev>
In-Reply-To: <549247@nixpkgs.nixlore.dev>
References: <549247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549247/commits/065a4fb0be20430ac71a5ec7a6b95746230aa8cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gtfs-realtime-bindings/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
index d28ce282cfd0..0a53df88beb5 100644
--- a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
+++ b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "gtfs-realtime-bindings";
-  version = "2.1.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "gtfs_realtime_bindings";
     inherit version;
-    hash = "sha256-FQfKOWKO6N8tOq44+e7YgdSoKqgkaTDWCLpkKNXKOlY=";
+    hash = "sha256-v6dCbtU3s3S7/kEKmeeIze8bcAn+HlquLj4Lyf3KfXM=";
   };
 
   build-system = [ setuptools ];
