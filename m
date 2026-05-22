From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble_overlay: 1.5.857 -> 1.5.901
Date: Fri, 22 May 2026 16:23:06 +0000
Message-ID: <523077.patch.2495926e8bee@nixpkgs.nixlore.dev>
In-Reply-To: <523077@nixpkgs.nixlore.dev>
References: <523077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523077/commits/2495926e8beebfdcb33ae90a6cf2ce083b918ea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 50759da2fd1a..23f0d048e69b 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -216,14 +216,14 @@ let
     } source;
 
   source = rec {
-    version = "1.5.857";
+    version = "1.5.901";
 
     # Needs submodules
     src = fetchFromGitHub {
       owner = "mumble-voip";
       repo = "mumble";
       tag = "v${version}";
-      hash = "sha256-4ySak2nzT8p48waMgBc9kLrvFB8716e7p0G4trzuh1k=";
+      hash = "sha256-UBJH7EwfWvInuSD6ZALOKeVnWdfh/rmq8GVLG5URjOQ=";
       fetchSubmodules = true;
     };
   };
