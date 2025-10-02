From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-vm-tools: 12.5.2 -> 12.5.4
Date: Thu, 02 Oct 2025 08:06:16 +0000
Message-ID: <447943.patch.d0870554714e@nixpkgs.nixlore.dev>
In-Reply-To: <447943@nixpkgs.nixlore.dev>
References: <447943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447943/commits/d0870554714ebdc9e34ea00fc53fd7a6c8bb8294
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-41244
https://support.broadcom.com/web/ecx/support-content-notification/-/external/content/SecurityAdvisories/0/36149

Changes:
https://github.com/vmware/open-vm-tools/blob/stable-12.5.4/open-vm-tools/ChangeLog

Not-cherry-picked-because: unstable is using the 13.0 branch
---
 pkgs/by-name/op/open-vm-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index bc9b352a2284..c61cea8a0383 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -51,13 +51,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-vm-tools";
-  version = "12.5.2";
+  version = "12.5.4";
 
   src = fetchFromGitHub {
     owner = "vmware";
     repo = "open-vm-tools";
     tag = "stable-${finalAttrs.version}";
-    hash = "sha256-gKtPyLsmTrbA3aG/Jiod/oAl5aMpVm3enuCe+b7jsY4=";
+    hash = "sha256-lbdyZ3N8EExlVt5NSBcV5ifuwt7qQ+/E4nLMEqTggas=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/open-vm-tools";
