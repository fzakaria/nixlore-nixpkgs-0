From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osinfo-db: 20251212 -> 20260812
Date: Thu, 20 Aug 2026 21:56:31 +0000
Message-ID: <554829.patch.e37d5b48928f@nixpkgs.nixlore.dev>
In-Reply-To: <554829@nixpkgs.nixlore.dev>
References: <554829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554829/commits/e37d5b48928fb8bcc23dfd42b227d83ad9135856
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-5
---
 pkgs/by-name/os/osinfo-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osinfo-db/package.nix b/pkgs/by-name/os/osinfo-db/package.nix
index 38c7ec5e7189..aec6d370e716 100644
--- a/pkgs/by-name/os/osinfo-db/package.nix
+++ b/pkgs/by-name/os/osinfo-db/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osinfo-db";
-  version = "20251212";
+  version = "20260812";
 
   src = fetchurl {
-    url = "https://releases.pagure.org/libosinfo/osinfo-db-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BjeSUMkTBsmMuXJq9E6uWQnf3VRJ+QMx6QSuEiHY1ec=";
+    url = "https://gitlab.com/api/v4/projects/libosinfo%2Fosinfo-db/packages/generic/release-assets/v${finalAttrs.version}/osinfo-db-${finalAttrs.version}.tar.xz";
+    hash = "sha256-8T7W4eSAtSZtOcrX8AEP698CZd/EVXneL7NFQ7xrNd4=";
   };
 
   nativeBuildInputs = [
