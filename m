From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] async-profiler: 4.3 -> 4.5
Date: Tue, 21 Apr 2026 04:18:18 +0000
Message-ID: <511972.patch.b8172d3d689b@nixpkgs.nixlore.dev>
In-Reply-To: <511972@nixpkgs.nixlore.dev>
References: <511972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511972/commits/b8172d3d689b6de60810f3b16bb3f1f8985be487
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/async-profiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/async-profiler/package.nix b/pkgs/by-name/as/async-profiler/package.nix
index 853007379864..61eee0e56f03 100644
--- a/pkgs/by-name/as/async-profiler/package.nix
+++ b/pkgs/by-name/as/async-profiler/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "async-profiler";
-  version = "4.3";
+  version = "4.5";
 
   src = fetchFromGitHub {
     owner = "async-profiler";
     repo = "async-profiler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wysOjirCfxm0SmwDW7GS+S73lAT8/0g4avu7T5+qy2Q=";
+    hash = "sha256-H3NBWyCjyuQkQ7HZ+B8ycBGIvQWdQDkx2SpQr+0gL08=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
