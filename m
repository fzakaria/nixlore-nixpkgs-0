From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cwtch-ui: make flutterBuildFlags a bit more readable
Date: Sat, 05 Dec 2026 23:04:01 +0000
Message-ID: <598128.patch.e0c88cfeac00@nixpkgs.nixlore.dev>
In-Reply-To: <598128@nixpkgs.nixlore.dev>
References: <598128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598128/commits/e0c88cfeac00750c6b204c72c1aba5ddd9534aa0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch-ui/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index 25e2a528e84b..8d1e2993e121 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -27,10 +27,8 @@ flutter344.buildFlutterApplication (finalAttrs: {
   gitHashes = lib.importJSON ./git-hashes.json;
 
   flutterBuildFlags = [
-    "--dart-define"
-    "BUILD_VER=${finalAttrs.version}"
-    "--dart-define"
-    "BUILD_DATE=1980-01-01-00:00"
+    "--dart-define=BUILD_VER=${finalAttrs.version}"
+    "--dart-define=BUILD_DATE=1980-01-01-00:00"
   ];
 
   # These things are added to LD_LIBRARY_PATH, but not PATH
