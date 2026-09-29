From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cytoscape: 3.10.4 -> 3.10.5
Date: Tue, 29 Sep 2026 06:53:36 +0000
Message-ID: <568160.patch.d8973b37c1ad@nixpkgs.nixlore.dev>
In-Reply-To: <568160@nixpkgs.nixlore.dev>
References: <568160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568160/commits/d8973b37c1ad738c52c39141d20eac67fb660df5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cytoscape/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cytoscape/package.nix b/pkgs/by-name/cy/cytoscape/package.nix
index 7670861aefda..a2d323e4e5eb 100644
--- a/pkgs/by-name/cy/cytoscape/package.nix
+++ b/pkgs/by-name/cy/cytoscape/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cytoscape";
-  version = "3.10.4";
+  version = "3.10.5";
 
   src = fetchurl {
     url = "https://github.com/cytoscape/cytoscape/releases/download/${finalAttrs.version}/cytoscape-unix-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-gHCU97AfBzo4r+F+Fc5lHd+kQtj/NsoCNipAhv5O7sE=";
+    sha256 = "sha256-g5ViPcLhbyGQB1SIJZRwsniKO7+I3ieiYK00O44eo5s=";
   };
 
   patches = [
