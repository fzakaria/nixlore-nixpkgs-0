From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpris: 1.2 -> 1.3
Date: Sat, 19 Sep 2026 21:53:21 +0000
Message-ID: <565057.patch.a4091b071425@nixpkgs.nixlore.dev>
In-Reply-To: <565057@nixpkgs.nixlore.dev>
References: <565057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565057/commits/a4091b0714254ea56d7a9bb4a55ba7fecde726b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/mpris.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpris.nix b/pkgs/by-name/mp/mpv/scripts/mpris.nix
index 3720a6a0029c..73b919eb485c 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpris.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpris.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpv-mpris";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "hoyon";
     repo = "mpv-mpris";
     rev = finalAttrs.version;
-    hash = "sha256-Q2kNaXZtI6U+x2f00x5CiHZq4o64xFTNC/3W4IiP0+4=";
+    hash = "sha256-jPncHlY2fIUzURhQ35ude1D8WkKQurAOdPedz1/osBU=";
   };
   passthru.updateScript = gitUpdater { };
 
