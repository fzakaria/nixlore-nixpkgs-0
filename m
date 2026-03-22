From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-desktop: 1.1.7714 -> 1.20186.1
Date: Sun, 22 Mar 2026 01:00:52 +0000
Message-ID: <502081.patch.3a068a08a725@nixpkgs.nixlore.dev>
In-Reply-To: <502081@nixpkgs.nixlore.dev>
References: <502081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502081/commits/3a068a08a725e027a6b7902efb52cbd7c0bedaf1
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-desktop/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
index 38b27a22c012..3e2ccedb23bb 100644
--- a/pkgs/by-name/cl/claude-desktop/package.nix
+++ b/pkgs/by-name/cl/claude-desktop/package.nix
@@ -11,12 +11,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "claude-desktop";
-  version = "1.1.7714";
-  release = "3bd6f69326a0abac98bb269c29140e2a543cad64";
+  version = "1.20186.1";
+  release = "df1d8a339dfabcf359af7144fe142b59ff7d9a0f";
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://downloads.claude.ai/releases/darwin/universal/${finalAttrs.version}/Claude-${finalAttrs.release}.zip";
-    hash = "sha256-JeT0NYGteP0eU0/7AYaN9px4dpu4PiQkecg4WxN4RE4=";
+    hash = "sha256-JQYp6pXMlcDbRpYqwzCVw/ILGndqquTfeqUflhceeGY=";
   };
 
   dontUnpack = true;
