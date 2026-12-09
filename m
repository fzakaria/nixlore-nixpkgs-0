From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rogcat: 0.5.0 -> 0.5.1
Date: Wed, 09 Dec 2026 18:56:10 +0000
Message-ID: <599975.patch.42226fc08cc7@nixpkgs.nixlore.dev>
In-Reply-To: <599975@nixpkgs.nixlore.dev>
References: <599975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599975/commits/42226fc08cc76e8c5f1e58a6eba6c412b9bbe79c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogcat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rogcat/package.nix b/pkgs/by-name/ro/rogcat/package.nix
index 327fa9f487b4..9bc75e46d7e5 100644
--- a/pkgs/by-name/ro/rogcat/package.nix
+++ b/pkgs/by-name/ro/rogcat/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rogcat";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "flxo";
     repo = "rogcat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nXKvepuiBDIGo8Gga5tbbT/mnC6z+HipV5XYtlrURRU=";
+    hash = "sha256-bQEpwDDzo1rQ5g99sWT9lHkFBfsrmlkIMtKMeL9sm70=";
   };
 
-  cargoHash = "sha256-cl09j96UfLvga4cJBSd1he9nfW3taQMY2e+UPltNQMI=";
+  cargoHash = "sha256-MO3YtcabrvHGrRUlR6Hr/yrcuxfhzimjm6hr3mPghUQ=";
 
   nativeBuildInputs = [
     pkg-config
