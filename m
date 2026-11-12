From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-dash-n-grab: 0.9.3 -> 0.9.6
Date: Thu, 12 Nov 2026 11:24:03 +0000
Message-ID: <587142.patch.227e6f97e8e0@nixpkgs.nixlore.dev>
In-Reply-To: <587142@nixpkgs.nixlore.dev>
References: <587142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587142/commits/227e6f97e8e0661e75bbcdd098cf00498da0e168
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-dash-n-grab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-dash-n-grab/package.nix b/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
index 69819d96a2d1..12afd9a44c8b 100644
--- a/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
+++ b/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana-dash-n-grab";
-  version = "0.9.3";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "esnet";
     repo = "gdg";
-    sha256 = "sha256-K8/NhTFfYk9oL2wpRxFLobEx3aW6fx7PzLxf5wFNbFY=";
+    sha256 = "sha256-4OIiP67TLyxglW/i0ttlmE03lORMrv6MCBbKfS6qm04=";
   };
 
-  vendorHash = "sha256-8ZIu9U6OFRD4pu8K/AUBesX/SRyMkOKi8cdScHBdKnk=";
+  vendorHash = "sha256-QScLdWYiFaWpnXVZpbUAOvY//6qCAOR/k8fvQwLg8Gw=";
 
   ldflags = [
     "-s"
