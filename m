From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beets-alternatives: 0.14.4 -> 0.14.5
Date: Tue, 13 Oct 2026 22:35:02 +0000
Message-ID: <573810.patch.2ead2fb5d6b7@nixpkgs.nixlore.dev>
In-Reply-To: <573810@nixpkgs.nixlore.dev>
References: <573810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573810/commits/2ead2fb5d6b775cdc198c36ed0df7b505d57693c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/beets-alternatives/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
index 29fbb34be214..b5f74ecbb922 100644
--- a/pkgs/development/python-modules/beets-alternatives/default.nix
+++ b/pkgs/development/python-modules/beets-alternatives/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "beets-alternatives";
-  version = "0.14.4";
+  version = "0.14.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     tag = "v${version}";
-    hash = "sha256-jRVzKqvGvAKn3D3s1KEqF7uh9S28Yw4TarMRVRBB6ug=";
+    hash = "sha256-PcaEvQRZoJ+iKlnCGoxz2ikJ2QAJKFDVKF29GSgDp/U=";
   };
 
   build-system = [
