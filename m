From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubevirt: 1.9.1 -> 1.10.0
Date: Wed, 18 Nov 2026 22:19:31 +0000
Message-ID: <590107.patch.1603b95c6fd2@nixpkgs.nixlore.dev>
In-Reply-To: <590107@nixpkgs.nixlore.dev>
References: <590107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590107/commits/1603b95c6fd2e93a39b3069c86a9b36b5a401f72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubevirt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubevirt/package.nix b/pkgs/by-name/ku/kubevirt/package.nix
index 9dc06103d4b2..88186f20e3d0 100644
--- a/pkgs/by-name/ku/kubevirt/package.nix
+++ b/pkgs/by-name/ku/kubevirt/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubevirt";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "kubevirt";
     repo = "kubevirt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PZZzFJF/zJcElI+JYPV6o4R0S4EPGnJEdH1yTTdweok=";
+    hash = "sha256-u751R3855L2A3kLXryRmh1gg+oh2gFYwpBfOLh1Vtcs=";
   };
 
   vendorHash = null;
