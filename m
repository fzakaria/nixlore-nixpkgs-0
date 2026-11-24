From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goperf: 0-unstable-2026-10-09 -> 0-unstable-2026-11-17
Date: Tue, 24 Nov 2026 15:51:09 +0000
Message-ID: <592629.patch.22046e5b92bf@nixpkgs.nixlore.dev>
In-Reply-To: <592629@nixpkgs.nixlore.dev>
References: <592629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592629/commits/22046e5b92bff642e6ed27fceead692975aba668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goperf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goperf/package.nix b/pkgs/by-name/go/goperf/package.nix
index 8d93b3b0cd42..4b5cc83bb4c2 100644
--- a/pkgs/by-name/go/goperf/package.nix
+++ b/pkgs/by-name/go/goperf/package.nix
@@ -9,15 +9,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "goperf";
-  version = "0-unstable-2026-10-09";
+  version = "0-unstable-2026-11-17";
 
   src = fetchgit {
     url = "https://go.googlesource.com/perf";
-    rev = "be2c69fb417e05de5fec05c732911f4c5f172606";
-    hash = "sha256-Ura+yZPbWLQDB/R+OTSrUpKZtEjDvpitdpabKgDSm2M=";
+    rev = "4febdb082b2ce2a0f9f6f496698aa5a2273279b8";
+    hash = "sha256-nHcqLEsIkT6GaF42hKsgGcoqCFgHY8bmPf5kdccjVE8=";
   };
 
-  vendorHash = "sha256-caW4rox/r2eq0HxACaAsuDLAeGIKUiLgKtJol8OXzDE=";
+  vendorHash = "sha256-wJDyOBQ6aoOSv81QjCj+sUSeFkyvTnbNQLmG4H3eyDs=";
 
   # httptest: failed to listen on a port
   __darwinAllowLocalNetworking = true;
