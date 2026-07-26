From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlrctl: modernize
Date: Sun, 26 Jul 2026 21:14:09 +0000
Message-ID: <546065.patch.b0d975f17ef2@nixpkgs.nixlore.dev>
In-Reply-To: <546065@nixpkgs.nixlore.dev>
References: <546065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546065/commits/b0d975f17ef282aff7cc9e035730c55c9d715112
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wl/wlrctl/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wlrctl/package.nix b/pkgs/by-name/wl/wlrctl/package.nix
index 1b8a9d3e764c..d539f1118f93 100644
--- a/pkgs/by-name/wl/wlrctl/package.nix
+++ b/pkgs/by-name/wl/wlrctl/package.nix
@@ -18,11 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromSourcehut {
     owner = "~brocellous";
     repo = "wlrctl";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5mDcCSHbZMbfXbksAO4YhELznKpanse7jtbtfr09HL0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5mDcCSHbZMbfXbksAO4YhELznKpanse7jtbtfr09HL0=";
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
+
   depsBuildBuild = [
     pkg-config
   ];
