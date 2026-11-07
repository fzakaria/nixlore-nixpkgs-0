From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-xmpp-alerts: 0.6.0 -> 0.7.0
Date: Sat, 07 Nov 2026 15:46:53 +0000
Message-ID: <584545.patch.bd604897f7c5@nixpkgs.nixlore.dev>
In-Reply-To: <584545@nixpkgs.nixlore.dev>
References: <584545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584545/commits/bd604897f7c554856931f3a4f6ffb45074b883a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix b/pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix
index 97d8337c022d..6c30be9fbd62 100644
--- a/pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix
+++ b/pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "prometheus-xmpp-alerts";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "prometheus-xmpp-alerts";
     rev = "v${version}";
-    sha256 = "sha256-kXcadJnPPhMKF/1CHMLdGCqWouAKDBFTdvPpn80yK4A=";
+    sha256 = "sha256-Sag0Nm6tWGC03C+2aOMlLCZtlfj+E043tDZxR64K/Ro=";
   };
 
   postPatch = ''
