From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skeema: 1.14.1 -> 1.14.2
Date: Fri, 30 Oct 2026 03:08:59 +0000
Message-ID: <580791.patch.c6bcfbe5e829@nixpkgs.nixlore.dev>
In-Reply-To: <580791@nixpkgs.nixlore.dev>
References: <580791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580791/commits/c6bcfbe5e82966dd0e6e62bba1df150a4c5e23fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skeema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skeema/package.nix b/pkgs/by-name/sk/skeema/package.nix
index 6f71d6c6b452..b5190fbd2bd6 100644
--- a/pkgs/by-name/sk/skeema/package.nix
+++ b/pkgs/by-name/sk/skeema/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "skeema";
-  version = "1.14.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "skeema";
     repo = "skeema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-enp51IdhRNcbUBf/+RAJktrltPz7aGISFssMcqbu6Gc=";
+    hash = "sha256-MjhzCQI+91Z+Sg0+5uZFTY63xwTiW5JOZWFi+CXQHVA=";
   };
 
   vendorHash = null;
