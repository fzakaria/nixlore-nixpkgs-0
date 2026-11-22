From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] dep-scan: update test datasets
Date: Sun, 22 Nov 2026 09:45:31 +0000
Message-ID: <591673.patch.9e77c9c4fc69@nixpkgs.nixlore.dev>
In-Reply-To: <591673@nixpkgs.nixlore.dev>
References: <591673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591673/commits/9e77c9c4fc6960ab745577195e1a49118fea2c37
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/de/dep-scan/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index 88f21b76ea6b..96168dee73f7 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -95,16 +95,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
     updateScript = ./update.sh;
     vdb = {
       index = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/data.index.vdb6";
-        hash = "sha256-UyE0xiLT0T4ygBdEvDi4VQW/vxwalN6YV9EJ9RoLYy4=";
+        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/data.index.vdb6";
+        hash = "sha256-PVWyNVV+vHWELLA0QxI47fhCbrlvXJXM2llL14vMtg4=";
       };
       data = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/data.vdb6";
-        hash = "sha256-k5QIowFD8H/hwaRz1p8RXlFEIrKjnFUtxtZTfD67B+U=";
+        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/data.vdb6";
+        hash = "sha256-Q/+xYfq5BtSH+c0RMwUDBu10kcmjnDeKD3kH5oVUxzM=";
       };
       meta = fetchurl {
-        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/40609f230dd7c83178e054e0219c367b49a2c920/app-2y/vdb.meta";
-        hash = "sha256-eQB0dHlNw31sKsRcVUByhIfuIN35+m3VAcBHIfusNPY=";
+        url = "https://huggingface.co/datasets/AppThreat/vdb/resolve/207ab805b2656679bb649b2ff6aef4fa875fade5/app-2y/vdb.meta";
+        hash = "sha256-l8BJHoetvxV2YJQLPo9n/3AB01XvSKgj5HbQc2hSqxY=";
       };
     };
 
