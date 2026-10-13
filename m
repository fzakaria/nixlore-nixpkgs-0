From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble, murmur: 1.5.915 -> 1.5.939
Date: Tue, 13 Oct 2026 01:02:52 +0000
Message-ID: <573429.patch.ae01ef5a8be0@nixpkgs.nixlore.dev>
In-Reply-To: <573429@nixpkgs.nixlore.dev>
References: <573429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573429/commits/ae01ef5a8be0781a7e2c938f5cfe3780321f9070
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mumble.info/blog/mumble-1.5.939/

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit f7713071648254be13d44a5ad0bca1df8d7505fb)
---
 pkgs/applications/networking/mumble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 4b35a7438f79..5339b7922b1c 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -218,14 +218,14 @@ let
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
