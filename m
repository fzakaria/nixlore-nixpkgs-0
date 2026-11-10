From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falcoctl: 0.14.0 -> 0.14.3
Date: Tue, 10 Nov 2026 10:29:18 +0000
Message-ID: <586036.patch.e180fa10b5d2@nixpkgs.nixlore.dev>
In-Reply-To: <586036@nixpkgs.nixlore.dev>
References: <586036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586036/commits/e180fa10b5d2b363e2e94b4c30c2a83664912fe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/falcoctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/falcoctl/package.nix b/pkgs/by-name/fa/falcoctl/package.nix
index 980dbb629828..a1a2be8b8c25 100644
--- a/pkgs/by-name/fa/falcoctl/package.nix
+++ b/pkgs/by-name/fa/falcoctl/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "falcoctl";
-  version = "0.14.0";
+  version = "0.14.3";
 
   src = fetchFromGitHub {
     owner = "falcosecurity";
     repo = "falcoctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zY6SU9ker5wt6hvbSPap/0IHm7y1TXDGGgay65hRBIc=";
+    hash = "sha256-3EsJiK9Cou+FD3nDbE+j7qGXg2FWmXbg3Mu+UBfptlo=";
   };
 
-  vendorHash = "sha256-Q0u3dHpKh+fO3cAin5RCCn3Hj5SrVDio7IbOWBpIqJE=";
+  vendorHash = "sha256-U7gWIYh8QLMo/Y1dWv1InRDcAfLTq+5LuWqAABF0SVA=";
 
   ldflags = [
     "-s"
