From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] babeldoc: sort dependencies
Date: Tue, 04 Aug 2026 07:52:46 +0000
Message-ID: <549055.patch.bdcb3c0cf41b@nixpkgs.nixlore.dev>
In-Reply-To: <549055@nixpkgs.nixlore.dev>
References: <549055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549055/commits/bdcb3c0cf41b72526332465411a90a5e2ac820c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babeldoc/package.nix | 36 ++++++++++++++--------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ba/babeldoc/package.nix b/pkgs/by-name/ba/babeldoc/package.nix
index c8605f1100e3..fc003ca6e1ba 100644
--- a/pkgs/by-name/ba/babeldoc/package.nix
+++ b/pkgs/by-name/ba/babeldoc/package.nix
@@ -28,39 +28,39 @@ python3Packages.buildPythonApplication (finalAttrs: {
     with python3Packages;
     [
       bitstring
+      chardet
+      charset-normalizer
       configargparse
+      cryptography
+      freetype-py
       httpx
       huggingface-hub
+      hyperscan
+      levenshtein
+      msgpack
       numpy
       onnx
       onnxruntime
       openai
+      opencv-python-headless
       orjson
-      charset-normalizer
-      cryptography
       peewee
       psutil
-      pymupdf
-      rich
-      toml
-      tqdm
-      xsdata
-      msgpack
       pydantic
-      tenacity
-      scikit-image
-      freetype-py
-      tiktoken
-      levenshtein
-      opencv-python-headless
-      rapidocr-onnxruntime
+      pymupdf
       pyzstd
-      hyperscan
+      rapidocr-onnxruntime
+      rich
       rtree
-      chardet
+      scikit-image
+      scikit-learn
       scipy
+      tenacity
+      tiktoken
+      toml
+      tqdm
       uharfbuzz
-      scikit-learn
+      xsdata
     ]
     ++ httpx.optional-dependencies.socks
     ++ (with xsdata.optional-dependencies; cli ++ lxml ++ soap);
