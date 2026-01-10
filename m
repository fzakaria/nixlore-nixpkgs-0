From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-python: update current python version
Date: Sat, 10 Jan 2026 21:09:00 +0000
Message-ID: <478820.patch.d0eb0fce71d9@nixpkgs.nixlore.dev>
In-Reply-To: <478820@nixpkgs.nixlore.dev>
References: <478820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478820/commits/d0eb0fce71d97f8cc88dfb0266d8a1acb56b9b66
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-python.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index b02b749577a9..47b2133368b3 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -55,12 +55,12 @@ let
       constituents = [
         jobs.nixos-render-docs.x86_64-linux # Used in nixos manual
         jobs.remarshal_0_17.x86_64-linux # Used in pkgs.formats.yaml_1_1
-        jobs.python312Packages.afdko.x86_64-linux # Used in noto-fonts-color-emoji
-        jobs.python312Packages.buildcatrust.x86_64-linux # Used in pkgs.cacert
-        jobs.python312Packages.colorama.x86_64-linux # Used in nixos test-driver
-        jobs.python312Packages.ptpython.x86_64-linux # Used in nixos test-driver
-        jobs.python312Packages.requests.x86_64-linux # Almost ubiquous package
-        jobs.python312Packages.sphinx.x86_64-linux # Document creation for many packages
+        jobs.python313Packages.afdko.x86_64-linux # Used in noto-fonts-color-emoji
+        jobs.python313Packages.buildcatrust.x86_64-linux # Used in pkgs.cacert
+        jobs.python313Packages.colorama.x86_64-linux # Used in nixos test-driver
+        jobs.python313Packages.ptpython.x86_64-linux # Used in nixos test-driver
+        jobs.python313Packages.requests.x86_64-linux # Almost ubiquous package
+        jobs.python313Packages.sphinx.x86_64-linux # Document creation for many packages
       ];
     };
 
