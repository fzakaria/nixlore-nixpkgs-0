From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-rust-analyzer: 0-unstable-2026-10-01 -> 0-unstable-2026-11-05
Date: Thu, 05 Nov 2026 22:21:15 +0000
Message-ID: <583801.patch.a0996710be63@nixpkgs.nixlore.dev>
In-Reply-To: <583801@nixpkgs.nixlore.dev>
References: <583801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583801/commits/a0996710be639f214f3fa012d978974217655fb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-rust-analyzer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-rust-analyzer/package.nix b/pkgs/by-name/co/coc-rust-analyzer/package.nix
index 1b77be213290..ad9b0762d554 100644
--- a/pkgs/by-name/co/coc-rust-analyzer/package.nix
+++ b/pkgs/by-name/co/coc-rust-analyzer/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-rust-analyzer";
-  version = "0-unstable-2026-10-01";
+  version = "0-unstable-2026-11-05";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-rust-analyzer";
-    rev = "3a898ba171e3cf3558b26f79d6bb2361faf2d9eb";
-    hash = "sha256-eNd4LbQJUKkyj2qeUGesYFJ1VPNayl8oD57k3Eu7z1Y=";
+    rev = "c0da93cce1a258104a6358aa84cc32472338e498";
+    hash = "sha256-1OJYCfafE2BDsBDNtVyXGz66tnnnIOl4Hd7aKQs2z5k=";
   };
 
-  npmDepsHash = "sha256-ut9hw6COc/amICmtLuos+Q8VOmi92IGcl8/wPykqVmU=";
+  npmDepsHash = "sha256-CLS6NyA2q0PDACqp5N/29PhhrxDb/D4aAAWFgmRW/co=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
