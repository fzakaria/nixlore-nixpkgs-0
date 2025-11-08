From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ogmios: 1.4.2 -> 1.4.3
Date: Sat, 08 Nov 2025 22:42:32 +0000
Message-ID: <459889.patch.4fcb6bb0efe9@nixpkgs.nixlore.dev>
In-Reply-To: <459889@nixpkgs.nixlore.dev>
References: <459889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459889/commits/4fcb6bb0efe980f125e24f810700af1da58d16f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ogmios/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ogmios/default.nix b/pkgs/development/python-modules/ogmios/default.nix
index 2a90cbd2807e..fb16b93c8ff1 100644
--- a/pkgs/development/python-modules/ogmios/default.nix
+++ b/pkgs/development/python-modules/ogmios/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "ogmios";
-  version = "1.4.2";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ogmios";
     inherit version;
-    hash = "sha256-L+BBuWhcQhnE9f+b860401WKTUcFxf7Ehji1MHCNqjo=";
+    hash = "sha256-+edW34O+OF+JyCoZSjxRwKS6JeXfaZ38+ykUpXwBJ1Q=";
   };
 
   build-system = [
