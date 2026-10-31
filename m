From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipe-viewer: 0.5.8 -> 0.6.0
Date: Sat, 31 Oct 2026 15:15:34 +0000
Message-ID: <581433.patch.3c416e2f1432@nixpkgs.nixlore.dev>
In-Reply-To: <581433@nixpkgs.nixlore.dev>
References: <581433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581433/commits/3c416e2f14325f9858cc9c7c2eb9565fe182fa76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipe-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipe-viewer/package.nix b/pkgs/by-name/pi/pipe-viewer/package.nix
index 06390e235191..8afe4556b082 100644
--- a/pkgs/by-name/pi/pipe-viewer/package.nix
+++ b/pkgs/by-name/pi/pipe-viewer/package.nix
@@ -43,13 +43,13 @@ let
 in
 perlPackages.buildPerlModule rec {
   pname = "pipe-viewer";
-  version = "0.5.8";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "trizen";
     repo = "pipe-viewer";
     tag = version;
-    hash = "sha256-24y/4NfGAyGkn9kUnuEoibkzUPBkgabE/Jp7NUNIHco=";
+    hash = "sha256-45oY/QJ8ta2VCXEmHQ5bvwVCY9JUXIp3CDCfLCCuU5I=";
   };
 
   nativeBuildInputs = [ makeWrapper ] ++ lib.optionals withGtk3 [ wrapGAppsHook3 ];
