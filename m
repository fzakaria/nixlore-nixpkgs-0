From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitrise: 3.4.1 -> 3.5.0
Date: Tue, 01 Dec 2026 09:19:36 +0000
Message-ID: <596029.patch.7046e630d25a@nixpkgs.nixlore.dev>
In-Reply-To: <596029@nixpkgs.nixlore.dev>
References: <596029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596029/commits/7046e630d25a74824a681b8c3b168a24f8dbf1af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitrise/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
index 0ab6a259d5b6..cf000f32d2d1 100644
--- a/pkgs/by-name/bi/bitrise/package.nix
+++ b/pkgs/by-name/bi/bitrise/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "bitrise";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "bitrise-io";
     repo = "bitrise";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FOsXXITDspp+ImWJ0Y/nttFqYuRIqd9cP/kN7Tps388=";
+    hash = "sha256-nLMg7WwSmX55cvPKCMJfJNXEvWiKWSE+b3/jxDXVee8=";
   };
 
   # many tests rely on writable $HOME/.bitrise and require network access
