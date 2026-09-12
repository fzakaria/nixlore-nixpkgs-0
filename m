From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-smi: 6.3.0 -> 6.5.0
Date: Sat, 12 Sep 2026 06:07:10 +0000
Message-ID: <562482.patch.119d1c2b5dba@nixpkgs.nixlore.dev>
In-Reply-To: <562482@nixpkgs.nixlore.dev>
References: <562482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562482/commits/119d1c2b5dbad1b48bc3cc00e01a21f0b4c573e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-smi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
index 83655bc79b92..7fa2cfce12b8 100644
--- a/pkgs/by-name/tt/tt-smi/package.nix
+++ b/pkgs/by-name/tt/tt-smi/package.nix
@@ -8,7 +8,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tt-smi";
-  version = "6.3.0";
+  version = "6.5.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tenstorrent";
     repo = "tt-smi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WOg8dHY1LfGGk4iZYHcwVTlHgHZPwL3TYw/spxbeTPY=";
+    hash = "sha256-JV9LSSeKm5su0ttOKYoCyhNxuYIWd0B9F6eRJWPhUr4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
