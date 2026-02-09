From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cagent: 1.20.0 -> 1.20.6
Date: Mon, 09 Feb 2026 04:37:29 +0000
Message-ID: <488589.patch.533384de6c1e@nixpkgs.nixlore.dev>
In-Reply-To: <488589@nixpkgs.nixlore.dev>
References: <488589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488589/commits/533384de6c1e83b0fca5d1d0f7df7ffffd10d720
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cagent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cagent/package.nix b/pkgs/by-name/ca/cagent/package.nix
index d32995da0f48..2dc3bc531adf 100644
--- a/pkgs/by-name/ca/cagent/package.nix
+++ b/pkgs/by-name/ca/cagent/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "cagent";
-  version = "1.20.0";
+  version = "1.20.6";
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "cagent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HOQibgT9R7Ic1tGtgjSB+nSWKID6TD1Yt6tr37Voa7w=";
+    hash = "sha256-jcJxzdtU0Zzov7EKvJCxgbrfwMcI4k7OgHVrb5S4fs8=";
   };
 
-  vendorHash = "sha256-8NXiIxaq+03+LrHFBaxZ4YFb0sqYikajgk5gYXTn3Rs=";
+  vendorHash = "sha256-aldMwGMRF8VhdgNwp/wrRR1kLmiGsi76rmTGcKutm7c=";
 
   # Disable tests: Networked model providers and writable cache directories are required.
   doCheck = false;
