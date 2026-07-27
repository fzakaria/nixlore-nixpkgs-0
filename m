From: "lavecat" <lirus12345.lave@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: 1.5.901 -> 1.5.915
Date: Mon, 27 Jul 2026 10:39:43 +0000
Message-ID: <546245.patch.62f7b06986f4@nixpkgs.nixlore.dev>
In-Reply-To: <546245@nixpkgs.nixlore.dev>
References: <546245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546245/commits/62f7b06986f43d87a8a6e2e6d5b6c44b70c437ff
X-GitHub-Login: lavecat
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
