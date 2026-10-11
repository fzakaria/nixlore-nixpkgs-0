From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble_overlay: 1.5.915 -> 1.5.939
Date: Sun, 11 Oct 2026 17:01:22 +0000
Message-ID: <572888.patch.256a88a38194@nixpkgs.nixlore.dev>
In-Reply-To: <572888@nixpkgs.nixlore.dev>
References: <572888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572888/commits/256a88a3819435254870a767cb9923a159e0cb9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 39a9a98fbffd..e729c9940496 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -219,14 +219,14 @@ let
     } source;
 
   source = rec {
-    version = "1.5.915";
+    version = "1.5.939";
 
     # Needs submodules
     src = fetchFromGitHub {
       owner = "mumble-voip";
       repo = "mumble";
       tag = "v${version}";
-      hash = "sha256-pbO+V8p/vqn+jIFWvcHOKhpr1Nv0nXaHG9lFiMRTntM=";
+      hash = "sha256-tQZuyEunxYvl6HHLqI2Yu5Vl/NsW2QsNdMP1yP+MOYs=";
       fetchSubmodules = true;
     };
   };
