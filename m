From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpc: 4.0.0 -> 5.0.0
Date: Mon, 06 Jul 2026 10:10:46 +0000
Message-ID: <538933.patch.7f24c4054df4@nixpkgs.nixlore.dev>
In-Reply-To: <538933@nixpkgs.nixlore.dev>
References: <538933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538933/commits/7f24c4054df4761959806aed6705d01499d3fef3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cp/cpc/package.nix b/pkgs/by-name/cp/cpc/package.nix
index f74b2a9d62d7..71879cb074f9 100644
--- a/pkgs/by-name/cp/cpc/package.nix
+++ b/pkgs/by-name/cp/cpc/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cpc";
-  version = "4.0.0";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "kasper9n";
     repo = "cpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gd2bFOyPERcwTGurJJDMNrRjFq7smtkgFMGUXxZVwaI=";
+    hash = "sha256-reaKxnWGg3lIUFjCRwaX4HMb+f8371OFKffpBWR48w0=";
   };
 
-  cargoHash = "sha256-visApJ3DgQ1ohaQ2IE63bzdf0RuQI4NnpQqspP8WKjg=";
+  cargoHash = "sha256-DlxJolTdEqeoczIY0utECw1Xjn0LlyMBo6vLwCYhTjA=";
 
   meta = {
     mainProgram = "cpc";
