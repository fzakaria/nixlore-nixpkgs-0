From: "Vansh Singh Ruhela" <278967282+rootcoder007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] noqtis: 0.1.3 -> 0.1.4
Date: Sat, 31 Oct 2026 11:54:29 +0000
Message-ID: <581383.patch.91fc400ff213@nixpkgs.nixlore.dev>
In-Reply-To: <581383@nixpkgs.nixlore.dev>
References: <581383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581383/commits/91fc400ff21364a367bfba9d1d6c516b6a661021
X-GitHub-Login: rootcoder007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noqtis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noqtis/package.nix b/pkgs/by-name/no/noqtis/package.nix
index 67bdbf657a10..17f2f5ebab78 100644
--- a/pkgs/by-name/no/noqtis/package.nix
+++ b/pkgs/by-name/no/noqtis/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noqtis";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "rootcoder007";
     repo = "noqtis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9FmT+llPATTc7M8ilUxMfWtwUhniwLOOl3XNv9EE9yw=";
+    hash = "sha256-D760c4/YzyE5TOlSKqIPNcWsxbAm3fbXyNO+XcPMPes=";
   };
 
   strictDeps = true;
