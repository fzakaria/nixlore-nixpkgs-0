From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intersphinx-registry: 0.2611.10 -> 0.2612.2
Date: Wed, 09 Dec 2026 08:26:31 +0000
Message-ID: <599739.patch.72133960ebe4@nixpkgs.nixlore.dev>
In-Reply-To: <599739@nixpkgs.nixlore.dev>
References: <599739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599739/commits/72133960ebe4a5a5119c9572e180d595b330b190
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/intersphinx-registry/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intersphinx-registry/default.nix b/pkgs/development/python-modules/intersphinx-registry/default.nix
index 315448861334..045c1a3087f2 100644
--- a/pkgs/development/python-modules/intersphinx-registry/default.nix
+++ b/pkgs/development/python-modules/intersphinx-registry/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "intersphinx-registry";
-  version = "0.2611.10";
+  version = "0.2612.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Quansight-labs";
     repo = "intersphinx_registry";
     tag = finalAttrs.version;
-    hash = "sha256-wnhIBuTHWOAkw5pFEe83kpTo4Qc6mynnihOyYhcicvY=";
+    hash = "sha256-QhXE5NEWUBvmY+LxV7+HHIvGNGS4fDE9w7kEnTxhBt8=";
   };
 
   nativeBuildInputs = [
