From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblsl: 1.16.2 -> 1.17.5
Date: Tue, 13 Jan 2026 07:53:49 +0000
Message-ID: <479605.patch.37fd3d6346ee@nixpkgs.nixlore.dev>
In-Reply-To: <479605@nixpkgs.nixlore.dev>
References: <479605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479605/commits/37fd3d6346ee45ec57aa6f57ef3d83923738cef7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 0a1e5514b0ca..91a6cca57bb9 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblsl";
-  version = "1.16.2";
+  version = "1.17.5";
 
   src = fetchFromGitHub {
     owner = "sccn";
     repo = "liblsl";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-nmu7Kxk4U5sGO8Od9JR4id4V4mjeibj4AHjUYhpGPeo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xu/Bdv+aA+XG/fPBNDPcHELem17vaV86e6F8zfVI//o=";
   };
   passthru.updateScript = nix-update-script { };
 
