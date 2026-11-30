From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmi: 2.0.2 -> 2.0.4
Date: Mon, 30 Nov 2026 19:10:57 +0000
Message-ID: <595736.patch.0b735e9308f4@nixpkgs.nixlore.dev>
In-Reply-To: <595736@nixpkgs.nixlore.dev>
References: <595736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595736/commits/0b735e9308f41954c35290aefff6bf917ee46865
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmi/package.nix b/pkgs/by-name/wa/wasmi/package.nix
index 376b1c1dd68d..583dfab2770f 100644
--- a/pkgs/by-name/wa/wasmi/package.nix
+++ b/pkgs/by-name/wa/wasmi/package.nix
@@ -10,17 +10,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "wasmi";
-  version = "2.0.2";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "wasmi-labs";
     repo = "wasmi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b9Fuh07wRgfo+FYFbbH4y0DYw83ScZlhwUV5c4qkPYw=";
+    hash = "sha256-M0WvZ0/tM8qIfQ22l2p+uTyjL64a2NDDcg6w62+rlLg=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-op4QB2akkeO2MJHo25gPS5ZFYEYzqSAfcPkPrKA653s=";
+  cargoHash = "sha256-xuprvTCsbsbalEAw9rMUUli6D+kg2idYb6cRjyiEzjs=";
 
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
