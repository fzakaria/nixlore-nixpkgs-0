From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] octoprint.plugins.octopod: 0.3.18 -> 0.3.20
Date: Tue, 15 Sep 2026 07:05:17 +0000
Message-ID: <563470.patch.6fc2fb7cedc5@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/6fc2fb7cedc5049b9778747411759142970f2f7f
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gdombiak/OctoPrint-OctoPod/compare/0.3.18...0.3.20

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index e2bacd10132a..2022acf99cf1 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -369,14 +369,14 @@ in
 
   octopod = buildPlugin rec {
     pname = "octopod";
-    version = "0.3.18";
+    version = "0.3.20";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "gdombiak";
       repo = "OctoPrint-OctoPod";
       rev = version;
-      sha256 = "sha256-HLR5402hFlUX0MLg3HXE7bIHKNnOI0buGAViqDt8mLc=";
+      sha256 = "sha256-Nf795I/VuonbyGuNeCYABTQjcIRlZIDxrwyKqWyytu8=";
     };
 
     propagatedBuildInputs = with super; [ pillow ];
