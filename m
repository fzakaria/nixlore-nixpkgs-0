From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scip: 0.6.0 -> 0.6.1
Date: Fri, 03 Oct 2025 22:35:43 +0000
Message-ID: <448358.patch.4bf7679772b2@nixpkgs.nixlore.dev>
In-Reply-To: <448358@nixpkgs.nixlore.dev>
References: <448358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448358/commits/4bf7679772b243e4ab04b71788a27c4aa805634a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sourcegraph/scip/compare/v0.6.0...v0.6.1

Changelog: https://github.com/sourcegraph/scip/blob/refs/tags/v0.6.1/CHANGELOG.md
---
 pkgs/by-name/sc/scip/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scip/package.nix b/pkgs/by-name/sc/scip/package.nix
index 7ba2d321cc1e..e7f552274ce8 100644
--- a/pkgs/by-name/sc/scip/package.nix
+++ b/pkgs/by-name/sc/scip/package.nix
@@ -10,20 +10,19 @@
 
 buildGo124Module (finalAttrs: {
   pname = "scip";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "sourcegraph";
     repo = "scip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZyU1CmDBVDNP6zCXpvqEoQ3ttWNPGLCIjkj4mezUcKc=";
+    hash = "sha256-l68xhOMgwt+ySChk7BCyklcuC6r51GgobAg3lRLvOCU=";
   };
 
-  vendorHash = "sha256-RwBlzBqGd/xEaTL6m3sm6e/tcNUc7Mfdf213qzuMPug=";
+  vendorHash = "sha256-8HgeG/SXkM7ptOwKSi/PUH3VySxFqqoIpXI7bZtbO4A=";
 
   ldflags = [
     "-s"
-    "-w"
     "-X=main.Reproducible=true"
   ];
 
@@ -56,6 +55,6 @@ buildGo124Module (finalAttrs: {
     homepage = "https://github.com/sourcegraph/scip";
     changelog = "https://github.com/sourcegraph/scip/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [  ];
+    maintainers = [ ];
   };
 })
