From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.opensprinkler-card: 1.13.2 -> 1.14
Date: Sun, 29 Nov 2026 06:47:35 +0000
Message-ID: <594914.patch.2d7bc50b41a6@nixpkgs.nixlore.dev>
In-Reply-To: <594914@nixpkgs.nixlore.dev>
References: <594914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594914/commits/2d7bc50b41a6553271cbf13fd6f3dae0e1134974
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/opensprinkler-card/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/opensprinkler-card/package.nix
index 56c683656d48..ac913fd96975 100644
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
