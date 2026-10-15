From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-sound-theme: 1.9.0 -> 1.10.0
Date: Thu, 15 Oct 2026 04:39:57 +0000
Message-ID: <574246.patch.293b18c5a716@nixpkgs.nixlore.dev>
In-Reply-To: <574246@nixpkgs.nixlore.dev>
References: <574246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574246/commits/293b18c5a716681d3cc1d9e873c4dbd7803bbf4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-sound-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-sound-theme/package.nix b/pkgs/by-name/co/cosmic-sound-theme/package.nix
index cf92051568e5..0b6611c291be 100644
--- a/pkgs/by-name/co/cosmic-sound-theme/package.nix
+++ b/pkgs/by-name/co/cosmic-sound-theme/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cosmic-sound-theme";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-sound-theme";
     tag = "epoch-${finalAttrs.version}";
-    sha256 = "sha256-hFWTn73SutdOZGbhkcsBR1TNabB+IOrxRndwXaikqN8=";
+    sha256 = "sha256-TVB+GnFmrPf1+OdfQozFoi+P41oNNW+4qrKtVl08Bbg=";
   };
 
   strictDeps = true;
