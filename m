From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seadrive-gui: 3.0.18 -> 3.0.19
Date: Mon, 22 Dec 2025 15:31:24 +0000
Message-ID: <473327.patch.35927984f5dc@nixpkgs.nixlore.dev>
In-Reply-To: <473327@nixpkgs.nixlore.dev>
References: <473327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473327/commits/35927984f5dc7de65ca70c958e3a272884df816d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seadrive-gui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
index 87a6bed2e916..38d97e356b51 100644
--- a/pkgs/by-name/se/seadrive-gui/package.nix
+++ b/pkgs/by-name/se/seadrive-gui/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "seadrive-gui";
-  version = "3.0.18";
+  version = "3.0.19";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seadrive-gui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TAmLHoJmFZyGa0wMBBPBWYOOdBCiMBdVfrIBTCZ8Sig=";
+    hash = "sha256-gT0GKDy/tsQex3LNcBgMdZL2obtvU1BE4EAAIvIFiHM=";
   };
 
   # Fix cmake modernization warning.
