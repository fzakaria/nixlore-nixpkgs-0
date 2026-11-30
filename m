From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libretro.gearsystem: 3.9.12 -> 3.9.27
Date: Mon, 30 Nov 2026 16:36:33 +0000
Message-ID: <595658.patch.c1423d0adc75@nixpkgs.nixlore.dev>
In-Reply-To: <595658@nixpkgs.nixlore.dev>
References: <595658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595658/commits/c1423d0adc7506fde298df83813cfd55c00079c8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libretroPackages/cores/gearsystem.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
index 65a72f613b37..18a30390dfac 100644
--- a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
@@ -8,13 +8,13 @@
 
 mkLibretroCore (finalAttrs: {
   core = "gearsystem";
-  version = "3.9.12";
+  version = "3.9.27";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "gearsystem";
     tag = finalAttrs.version;
-    hash = "sha256-KMPhP8VHqDIGVTzmLo0a5HM84Wlef41whiXR3S9YQ0M=";
+    hash = "sha256-gLlp75fJcJ5MO+VNDWze2uPTLydMmb6FgB90Ow6CMeM=";
   };
 
   sourceRoot = "source/platforms/libretro";
