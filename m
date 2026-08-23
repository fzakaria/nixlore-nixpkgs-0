From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] release-python.nix: use named constituents in the aggregate
Date: Sun, 23 Aug 2026 05:17:08 +0000
Message-ID: <555622.patch.9305dec609e4@nixpkgs.nixlore.dev>
In-Reply-To: <555622@nixpkgs.nixlore.dev>
References: <555622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555622/commits/9305dec609e47f19923528af180ed1dd0dde0ef5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same change as for the other jobsets.
---
 pkgs/top-level/release-python.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 51407db2654f..51faf69aec8b 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -53,14 +53,14 @@ let
       name = "python-tested";
       meta.description = "Release-critical packages from the python package sets";
       constituents = [
-        jobs.nixos-render-docs.x86_64-linux # Used in nixos manual
-        jobs.remarshal.x86_64-linux # Used in pkgs.formats.yaml_1_1
-        jobs.python313Packages.afdko.x86_64-linux # Used in noto-fonts-color-emoji
-        jobs.python313Packages.buildcatrust.x86_64-linux # Used in pkgs.cacert
-        jobs.python313Packages.colorama.x86_64-linux # Used in nixos test-driver
-        jobs.python313Packages.ptpython.x86_64-linux # Used in nixos test-driver
-        jobs.python313Packages.requests.x86_64-linux # Almost ubiquous package
-        jobs.python313Packages.sphinx.x86_64-linux # Document creation for many packages
+        "nixos-render-docs.x86_64-linux" # Used in nixos manual
+        "remarshal.x86_64-linux" # Used in pkgs.formats.yaml_1_1
+        "python313Packages.afdko.x86_64-linux" # Used in noto-fonts-color-emoji
+        "python313Packages.buildcatrust.x86_64-linux" # Used in pkgs.cacert
+        "python313Packages.colorama.x86_64-linux" # Used in nixos test-driver
+        "python313Packages.ptpython.x86_64-linux" # Used in nixos test-driver
+        "python313Packages.requests.x86_64-linux" # Almost ubiquous package
+        "python313Packages.sphinx.x86_64-linux" # Document creation for many packages
       ];
     };
 
