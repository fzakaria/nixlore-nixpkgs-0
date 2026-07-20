From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: 1.5.901 -> 1.5.915
Date: Mon, 20 Jul 2026 04:55:27 +0000
Message-ID: <543707.patch.ef0f1d3a88c0@nixpkgs.nixlore.dev>
In-Reply-To: <543707@nixpkgs.nixlore.dev>
References: <543707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543707/commits/ef0f1d3a88c022de0a38acbb0c6a6358c113eeb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 604b5582985e..4b35a7438f79 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -218,14 +218,14 @@ let
     } source;
 
   source = rec {
-    version = "1.5.901";
+    version = "1.5.915";
 
     # Needs submodules
     src = fetchFromGitHub {
       owner = "mumble-voip";
       repo = "mumble";
       tag = "v${version}";
-      hash = "sha256-UBJH7EwfWvInuSD6ZALOKeVnWdfh/rmq8GVLG5URjOQ=";
+      hash = "sha256-pbO+V8p/vqn+jIFWvcHOKhpr1Nv0nXaHG9lFiMRTntM=";
       fetchSubmodules = true;
     };
   };
