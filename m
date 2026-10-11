From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble, murmur: 1.5.915 -> 1.5.939
Date: Sun, 11 Oct 2026 13:30:36 +0000
Message-ID: <572809.patch.f77130716482@nixpkgs.nixlore.dev>
In-Reply-To: <572809@nixpkgs.nixlore.dev>
References: <572809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572809/commits/f7713071648254be13d44a5ad0bca1df8d7505fb
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mumble.info/blog/mumble-1.5.939/

Signed-off-by: Felix Singer <felixsinger@posteo.net>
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
