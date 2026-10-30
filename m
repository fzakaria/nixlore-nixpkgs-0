From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.ghidra-delinker-extension: 0.9.2 -> 0.9.3
Date: Fri, 30 Oct 2026 21:54:42 +0000
Message-ID: <581155.patch.88138a52939e@nixpkgs.nixlore.dev>
In-Reply-To: <581155@nixpkgs.nixlore.dev>
References: <581155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581155/commits/88138a52939e2bf800a9b0e046ef318f812416d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra/extensions/ghidra-delinker-extension/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
index 990ec9f3dac1..abde488cc548 100644
--- a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
@@ -10,13 +10,13 @@
 }:
 ghidra.buildGhidraExtension (finalAttrs: {
   pname = "ghidra-delinker-extension";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "boricj";
     repo = "ghidra-delinker-extension";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zb/ynjIOzM+LDVpA1DXKz/oz/63J6yJvvoDN40+JLBc=";
+    hash = "sha256-7C8hVqYx8Q10SqMoZWicqi5SVNP1BQh33ENxaigDjzM=";
   };
 
   patches = [
