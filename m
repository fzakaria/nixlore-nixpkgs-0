From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sops: 3.12.0 -> 3.12.1
Date: Tue, 24 Feb 2026 13:02:12 +0000
Message-ID: <493655.patch.3fa356c4ab59@nixpkgs.nixlore.dev>
In-Reply-To: <493655@nixpkgs.nixlore.dev>
References: <493655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493655/commits/3fa356c4ab59081efbaead059cf46fb551d737f5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/getsops/sops/blob/main/CHANGELOG.md#3121

(cherry picked from commit 66c533e3d05ce3b6f7042c9e26eae2e9e800906a)
---
 pkgs/by-name/so/sops/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sops/package.nix b/pkgs/by-name/so/sops/package.nix
index 260323187d83..6ab092c0cd15 100644
--- a/pkgs/by-name/so/sops/package.nix
+++ b/pkgs/by-name/so/sops/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule (final: {
   pname = "sops";
-  version = "3.12.0";
+  version = "3.12.1";
 
   src = fetchFromGitHub {
     owner = "getsops";
     repo = final.pname;
     tag = "v${final.version}";
-    hash = "sha256-fmOBEu/WnDyk6Nd4vwAs9Qdr4XlXNGJPX9bX9JymEWA=";
+    hash = "sha256-65M6rv4dE2edm+k0mPDZkrOb/LY1Cyi4y1D7xaoOdfw=";
   };
 
   vendorHash = "sha256-dniVUk/PsF111UCujFY6zIKR1cp8c8ZawH2ywMef9hE=";
