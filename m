From: "Sascha Grunert" <sgrunert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cri-o-unwrapped: 1.36.0 -> 1.36.6
Date: Tue, 22 Sep 2026 06:39:25 +0000
Message-ID: <565755.patch.16fa945ddd9e@nixpkgs.nixlore.dev>
In-Reply-To: <565755@nixpkgs.nixlore.dev>
References: <565755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565755/commits/16fa945ddd9e3952db8431534cd93db1e06f0143
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-92574 (checkpoint restore bypasses destination security
context) and CVE-2026-15801 (insufficient validation during checkpoint
restore).

Not-cherry-picked-because: master tracks 1.37.x, this bumps the 1.36.x series
Signed-off-by: Sascha Grunert <sgrunert@redhat.com>
---
 pkgs/by-name/cr/cri-o-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cri-o-unwrapped/package.nix b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
index f5e6e26b088a..0cfc29cd0551 100644
--- a/pkgs/by-name/cr/cri-o-unwrapped/package.nix
+++ b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
@@ -17,13 +17,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cri-o";
-  version = "1.36.0";
+  version = "1.36.6";
 
   src = fetchFromGitHub {
     owner = "cri-o";
     repo = "cri-o";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I+oqb8TeI7dBX4ecmEEWNKM7EAdCfGWYv6dpz8emvuA=";
+    hash = "sha256-4Ven4XJilmSig+757hb9+arOSsJerQgNiTlfdLAiT3A=";
   };
   vendorHash = null;
 
