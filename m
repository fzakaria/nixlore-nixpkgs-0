From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] octoprint.plugins.firmwareupdater: 1.14.0 -> 1.15.0
Date: Tue, 15 Sep 2026 07:05:12 +0000
Message-ID: <563470.patch.3804515240ef@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/3804515240efa7ae22a34d41836e0e42de7d8c3c
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OctoPrint/OctoPrint-FirmwareUpdater/compare/1.14.0...1.15.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 31122c932614..cd71b8406bc2 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -192,14 +192,14 @@ in
 
   firmwareupdater = buildPlugin rec {
     pname = "firmwareupdater";
-    version = "1.14.0";
+    version = "1.15.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "OctoPrint";
       repo = "OctoPrint-FirmwareUpdater";
       rev = version;
-      sha256 = "sha256-CUNjM/IJJS/lqccZ2B0mDOzv3k8AgmDreA/X9wNJ7iY=";
+      sha256 = "sha256-Q/I2QkLM21DgwT/mM7ppAJRoIBOx1QMvI/FPUnRTrfs=";
     };
 
     propagatedBuildInputs = with super; [ pyserial ];
