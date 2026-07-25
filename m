From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.98.8 -> 1.98.9
Date: Sat, 25 Jul 2026 02:00:57 +0000
Message-ID: <545463.patch.4ad8bf26d489@nixpkgs.nixlore.dev>
In-Reply-To: <545463@nixpkgs.nixlore.dev>
References: <545463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545463/commits/4ad8bf26d4891875d610e965ac1b6d4ff9752f68
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.98.8...v1.98.9
Changelog: https://tailscale.com/changelog#client

Fixes the following security vulnerabilities:
- [TS-2026-004](https://tailscale.com/security-bulletins#ts-2026-004)
- [TS-2026-005](https://tailscale.com/security-bulletins#ts-2026-005)
- [TS-2026-006](https://tailscale.com/security-bulletins#ts-2026-006)
- [TS-2026-007](https://tailscale.com/security-bulletins#ts-2026-007)
- [TS-2026-008](https://tailscale.com/security-bulletins#ts-2026-008)
- [TS-2026-009](https://tailscale.com/security-bulletins#ts-2026-009)

(cherry picked from commit cf8f9a948b90e9f579dedfb01d355aa7189d3df5)
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 20591da1c3a3..6d6c8caffd8d 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -24,7 +24,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "tailscale";
-  version = "1.98.5";
+  version = "1.98.9";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
     owner = "tailscale";
     repo = "tailscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JaVCmMdZMaP/8RaNRmYpQOj+y/NfHuXdqp8qyWNYEqM=";
+    hash = "sha256-K8eQU/f5s6azGoOwN/0efmkP184t25aHBm5uZZNjIFg=";
   };
 
   vendorHash = "sha256-mbxLXR2TBgiwyVGfLmMR5xWk+0f66mPDas95Wla70Lk=";
