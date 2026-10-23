From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c3c: 0.8.5 -> 0.8.5_1
Date: Fri, 23 Oct 2026 16:47:02 +0000
Message-ID: <577944.patch.876cb8c9a60a@nixpkgs.nixlore.dev>
In-Reply-To: <577944@nixpkgs.nixlore.dev>
References: <577944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577944/commits/876cb8c9a60aab69233af380f6899e653a6600a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index 805e368058f2..5c5c9c81a06b 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -19,13 +19,13 @@ in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   pname = "c3c${optionalString debug "-debug"}";
-  version = "0.8.5";
+  version = "0.8.5_1";
 
   src = fetchFromGitHub {
     owner = "c3lang";
     repo = "c3c";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jgZh7/6CGBvhFnIxAGmNGV8QzDxqxjJmeqawVeDpz4o=";
+    hash = "sha256-O+TCFP5HWoRoWvVDOTaaQudYAJ5fKpyGguRtsKVOuaQ=";
   };
 
   cmakeBuildType = if debug then "Debug" else "Release";
