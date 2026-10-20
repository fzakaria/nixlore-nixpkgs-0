From: "lennart" <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] et: 0.1.2 -> 0.1.4
Date: Tue, 20 Oct 2026 15:13:54 +0000
Message-ID: <576441.patch.fefee5ddf9fe@nixpkgs.nixlore.dev>
In-Reply-To: <576441@nixpkgs.nixlore.dev>
References: <576441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576441/commits/fefee5ddf9fe8cc05a006870469905523aab7625
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/et/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/et/package.nix b/pkgs/by-name/et/et/package.nix
index e4478f3e3d68..0680d3bb213e 100644
--- a/pkgs/by-name/et/et/package.nix
+++ b/pkgs/by-name/et/et/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "et";
-  version = "0.1.2";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "oxzi";
     repo = "et";
     rev = finalAttrs.version;
-    sha256 = "0i0lgmnly8n7y4y6pb10pxgxyz8s5zk26k8z1g1578v1wan01lnq";
+    sha256 = "sha256-mJDRhi7osW4hsNVx3soLYqN9crwU7+kQUolCjqehQT4=";
   };
 
   buildInputs = [
