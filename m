From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-export: 3.9.3 -> 3.9.4
Date: Wed, 02 Dec 2026 03:00:26 +0000
Message-ID: <596389.patch.a139803dcdc7@nixpkgs.nixlore.dev>
In-Reply-To: <596389@nixpkgs.nixlore.dev>
References: <596389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596389/commits/a139803dcdc720bad148ce79957cdd5dcc74c6f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-export/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
index b86a82389c8b..3c7ad4bac603 100644
--- a/pkgs/by-name/si/signal-export/package.nix
+++ b/pkgs/by-name/si/signal-export/package.nix
@@ -8,13 +8,13 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "signal-export";
-  version = "3.9.3";
+  version = "3.9.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "signal_export";
-    hash = "sha256-i4VV1mOlUWz4mSXcSkMUB7mHnWlBu+6hcQR5oxshzqE=";
+    hash = "sha256-Q9nxisxJbGaMLdTkxNOZ5RQtXEG8O3V6GaPEADx32zM=";
   };
 
   build-system = with python3.pkgs; [
