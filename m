From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-dash-n-grab: 0.9.6 -> 0.10.0
Date: Fri, 04 Dec 2026 03:03:41 +0000
Message-ID: <597311.patch.fc119b5d7f77@nixpkgs.nixlore.dev>
In-Reply-To: <597311@nixpkgs.nixlore.dev>
References: <597311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597311/commits/fc119b5d7f7727e100587a515474c0437de95ab5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-dash-n-grab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-dash-n-grab/package.nix b/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
index 12afd9a44c8b..69cf2a0ffb39 100644
--- a/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
+++ b/pkgs/by-name/gr/grafana-dash-n-grab/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana-dash-n-grab";
-  version = "0.9.6";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "esnet";
     repo = "gdg";
-    sha256 = "sha256-4OIiP67TLyxglW/i0ttlmE03lORMrv6MCBbKfS6qm04=";
+    sha256 = "sha256-5pJ9mpQg8F4U+ojsXlazreuLlmSs0Gxg/mBnr9+9OsQ=";
   };
 
-  vendorHash = "sha256-QScLdWYiFaWpnXVZpbUAOvY//6qCAOR/k8fvQwLg8Gw=";
+  vendorHash = "sha256-RQWq1L/JaayO9bxkeJF2AqtnDiSn8bMnCJOlEw6yO9o=";
 
   ldflags = [
     "-s"
