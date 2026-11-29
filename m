From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.opensprinkler-card: 1.13.2 -> 1.14
Date: Sun, 29 Nov 2026 03:51:46 +0000
Message-ID: <594871.patch.072e6fdf462f@nixpkgs.nixlore.dev>
In-Reply-To: <594871@nixpkgs.nixlore.dev>
References: <594871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594871/commits/072e6fdf462f2423649947914a9446c86714d317
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/opensprinkler-card/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
index edd00418bde7..df3f42315fed 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
@@ -7,18 +7,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "opensprinkler-card";
-  version = "1.13.2";
+  version = "1.14";
 
   src = fetchFromGitHub {
     owner = "rianadon";
     repo = "opensprinkler-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ds5x/Ktughi1/jO3mSo0yALJoD+okl4W68EYlHqsMEg=";
+    hash = "sha256-SZXxr3L2OVdG4S5Ys/R0VGdn54Vh4vE7n5vG19vNJXE=";
   };
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-6zze/SzgZGaFOtGO/aEzX3JO+NdAI1H6nVuvILE74HI=";
+  npmDepsHash = "sha256-Se+FXzxuQBTa3cWcyAhsY8KmeNLXAEq+ArASuR8iCSE=";
 
   installPhase = ''
     runHook preInstall
