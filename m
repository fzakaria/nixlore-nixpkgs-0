From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] octoprint.plugins.marlingcodedocumentation: 0.13.0 -> 0.20.0
Date: Tue, 15 Sep 2026 07:05:14 +0000
Message-ID: <563470.patch.0c402411327d@nixpkgs.nixlore.dev>
In-Reply-To: <563470@nixpkgs.nixlore.dev>
References: <563470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563470/commits/0c402411327de2f96f97e952350e671036924909
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/costas-basdekis/MarlinGcodeDocumentation/compare/v0.13.0...v0.20.0

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 2b57aeb100d0..a2cd43e62cfb 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -254,14 +254,14 @@ in
 
   marlingcodedocumentation = buildPlugin rec {
     pname = "marlingcodedocumentation";
-    version = "0.13.0";
+    version = "0.20.0";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "costas-basdekis";
       repo = "MarlinGcodeDocumentation";
       rev = "v${version}";
-      sha256 = "sha256-3ay6iCxZk8QkFM/2Y14VTpPoxr6NXq14BFSHofn3q7I=";
+      sha256 = "sha256-UuSDrepr5ey2EFxQnOG+cqetRLrrqZEqs4kXAxMjoQc=";
     };
 
     meta = {
