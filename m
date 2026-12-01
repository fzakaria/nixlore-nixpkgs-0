From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: 2.4.5-unstable-2026-06-11 -> 2.4.6-unstable-2026-12-01
Date: Tue, 01 Dec 2026 15:51:02 +0000
Message-ID: <596154.patch.44fd092b382f@nixpkgs.nixlore.dev>
In-Reply-To: <596154@nixpkgs.nixlore.dev>
References: <596154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596154/commits/44fd092b382ffaac1b54c05a0003a1a05fab8587
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index f2186b511a3a..4afc152b900e 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -28,15 +28,15 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "fdroidserver";
-  version = "2.4.5-unstable-2026-06-11";
+  version = "2.4.6-unstable-2026-12-01";
 
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    rev = "00932d0a715b43b3ecf8da44826abf2ba65dd8b4";
-    hash = "sha256-ye+Zv8WreTXS+1dZZ6b56zPiRmcBrM2ea2nFcotrduQ=";
+    rev = "526c674c53f010878d3837adfe515866b475feef";
+    hash = "sha256-7B04VISGd4idXI/7gVLCgzqF3ChaF2SykB4PwgRtvm4=";
   };
 
   pythonRemoveDeps = [
