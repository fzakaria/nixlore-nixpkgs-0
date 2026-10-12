From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c3c: 0.8.4 -> 0.8.5
Date: Mon, 12 Oct 2026 00:43:22 +0000
Message-ID: <573031.patch.c966e55b8cac@nixpkgs.nixlore.dev>
In-Reply-To: <573031@nixpkgs.nixlore.dev>
References: <573031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573031/commits/c966e55b8cac6dc988b5b7a74e9272f6ef3ea728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c3/c3c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
index 08b98514e398..805e368058f2 100644
--- a/pkgs/by-name/c3/c3c/package.nix
+++ b/pkgs/by-name/c3/c3c/package.nix
@@ -19,13 +19,13 @@ in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
 
   pname = "c3c${optionalString debug "-debug"}";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "c3lang";
     repo = "c3c";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SuG27bZAnvtlZQHbrgZKufXawok5f3ePNU7fwmnVaqU=";
+    hash = "sha256-jgZh7/6CGBvhFnIxAGmNGV8QzDxqxjJmeqawVeDpz4o=";
   };
 
   cmakeBuildType = if debug then "Debug" else "Release";
