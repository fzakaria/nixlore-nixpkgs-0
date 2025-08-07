From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh: add runtime dependency: `gitMinimal`
Date: Thu, 07 Aug 2025 17:46:19 +0000
Message-ID: <431805.patch.d956743d609e@nixpkgs.nixlore.dev>
In-Reply-To: <431805@nixpkgs.nixlore.dev>
References: <431805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431805/commits/d956743d609e4ee6bf7d10f9a63fa4bab2d3746f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 358bb25f5556..5c7ea0a9eb16 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -6,12 +6,14 @@
   makeBinaryWrapper,
   fetchFromGitHub,
   nix-update-script,
+  gitMinimal,
   nvd,
   nix-output-monitor,
   buildPackages,
 }:
 let
   runtimeDeps = [
+    gitMinimal
     nvd
     nix-output-monitor
   ];
