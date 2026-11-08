From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: Add missing system dep aws-lc
Date: Sun, 08 Nov 2026 16:55:37 +0000
Message-ID: <585002.patch.02a1ce73fa5f@nixpkgs.nixlore.dev>
In-Reply-To: <585002@nixpkgs.nixlore.dev>
References: <585002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585002/commits/02a1ce73fa5f0021971b47e5d916066f2450b56d
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 2d95bb672b77..6959e7394111 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -18,6 +18,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
 
+  aws-lc,
   glib,
   kdePackages,
   libayatana-appindicator,
@@ -97,6 +98,7 @@ rustPlatform.buildRustPackage {
   ];
 
   buildInputs = [
+    aws-lc
     libayatana-appindicator
     libsoup_3
     openssl
