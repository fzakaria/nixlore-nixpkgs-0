From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maple-mono: 7.6 -> 7.9
Date: Mon, 05 Jan 2026 12:02:23 +0000
Message-ID: <477123.patch.3ba8eac1e868@nixpkgs.nixlore.dev>
In-Reply-To: <477123@nixpkgs.nixlore.dev>
References: <477123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477123/commits/3ba8eac1e868e141aceaaf5fced468561ddfffef
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/maple-font/default.nix |  2 +-
 pkgs/data/fonts/maple-font/hashes.json | 88 +++++++++++++-------------
 2 files changed, 45 insertions(+), 45 deletions(-)

diff --git a/pkgs/data/fonts/maple-font/default.nix b/pkgs/data/fonts/maple-font/default.nix
index 4e608b10636f..03b9366974b8 100644
--- a/pkgs/data/fonts/maple-font/default.nix
+++ b/pkgs/data/fonts/maple-font/default.nix
@@ -17,7 +17,7 @@ let
     }:
     stdenv.mkDerivation rec {
       inherit pname;
-      version = "7.6";
+      version = "7.9";
       src = fetchurl {
         url = "https://github.com/subframe7536/Maple-font/releases/download/v${version}/${pname}.zip";
         inherit hash;
diff --git a/pkgs/data/fonts/maple-font/hashes.json b/pkgs/data/fonts/maple-font/hashes.json
index 1025910086a8..7346d8bef1a0 100644
--- a/pkgs/data/fonts/maple-font/hashes.json
+++ b/pkgs/data/fonts/maple-font/hashes.json
@@ -1,46 +1,46 @@
 {
-  "MapleMono-CN-unhinted": "sha256-QnjRoW04WvGtgoKVm46U0Z0wImp2YVBdB/8LD37mfWk=",
-  "MapleMono-CN": "sha256-BF8VP6uZHgyuy/X0iie43jdJ6zyJUCXHlzHt6fOPEEQ=",
-  "MapleMono-NF-CN-unhinted": "sha256-8PSw/qGYXjpaazyY99bOQFbM+QOkJfizrmll8DTGwq8=",
-  "MapleMono-NF-CN": "sha256-q3wIvSszhOLyZkqvgvipQ2eEvG9K3Sf2o5hrpHS2vD8=",
-  "MapleMono-NF-unhinted": "sha256-7KEs6EtgfdO2DZIFGlHAWdIzKqKDaq7aRTG08HEYihw=",
-  "MapleMono-NF": "sha256-If/kKAFiyOs5NnxXeDOGsLSZRsCdhDmgOtP0SuN96pg=",
-  "MapleMono-OTF": "sha256-5XsHz8QsruS4oNfwazEfAWXSPr+mX+a5ayUPe5DF/nc=",
-  "MapleMono-TTF-AutoHint": "sha256-gmBHcBQk8GuWhdVF+TCB23Bh0raB5HVSwHNacVOScWM=",
-  "MapleMono-TTF": "sha256-n4kivPRcI80jEj7dRX3/SKyWHiBiiXXoY4jEV7eCSSI=",
-  "MapleMono-Variable": "sha256-8US2XL/RTIeWHatHeLv7/yWib5Vv7rdOyNC5qosRXw0=",
-  "MapleMono-Woff2": "sha256-f6khGfztBDMX8q7o9VlvLA2YikPoNDqxCf0KVxAR498=",
-  "MapleMonoNL-CN-unhinted": "sha256-qmtqUCoaWpqGIfIGOBlUU2WIm6vUOUP3S/SyUCCQSSE=",
-  "MapleMonoNL-CN": "sha256-rs5WcOBR9SYVsCFog6CY04RstSfZmbwo4HuwpeGw/V8=",
-  "MapleMonoNL-NF-CN-unhinted": "sha256-p8J1tiBXxus2xTvV884QjT8N19vV/uIlz/bCIIGCUp0=",
-  "MapleMonoNL-NF-CN": "sha256-aDutuElaeOrcKBjNxi096SEylvsSHVe5Fmcj3yoT19M=",
-  "MapleMonoNL-NF-unhinted": "sha256-fcAQa79JDpxB6A4bAGpY5K9RZhVTmoVnyHx72pRtHxE=",
-  "MapleMonoNL-NF": "sha256-HZByDLhGkJPDV7t0LXsINLDMYKso19bJD72MiWU/8N4=",
-  "MapleMonoNL-OTF": "sha256-4zjWL0g7BubP8lVswUe4nPuLHV0rBsAHD/TwmROVXdI=",
-  "MapleMonoNL-TTF-AutoHint": "sha256-9Q4MdpzfiTZB9QFbH3K2O66hkEQmJdgjPRA1iGG51yc=",
-  "MapleMonoNL-TTF": "sha256-PM5Dy1lU5MX5nilxHA34x5jBNYp4m8BknJ/aHrprxpY=",
-  "MapleMonoNL-Variable": "sha256-jvUfLi+DLTCHkdNuKMgcVp49MMeRiVVjwdIVXNKOaYc=",
-  "MapleMonoNL-Woff2": "sha256-SOCpyCMfXS9atPD2g58dTK67M61rJkoYOIolveCjVYY=",
-  "MapleMonoNormal-CN-unhinted": "sha256-X6cnYCp2V7pNLxeYE7BmxQncOfes6Vl4TTpONb10xrI=",
-  "MapleMonoNormal-CN": "sha256-FmZt06ZgRWTRemGMzxkQjU9B26FSQsAFXLc8b/Hv1Ko=",
-  "MapleMonoNormal-NF-CN-unhinted": "sha256-uRJEJVkcoAyK85V788UU29R9lH9Vuw9RbsrrSEOzdMU=",
-  "MapleMonoNormal-NF-CN": "sha256-nXENizBJawD/UgrYUNP9mU8m2mt9KH2Sy6vQeXFOmNI=",
-  "MapleMonoNormal-NF-unhinted": "sha256-qIDYALvHBz8g3V4/jaVAEz5ZIgfNSkLqrVv/AT6pRPM=",
-  "MapleMonoNormal-NF": "sha256-xWAhVQl9xsKXTJWNCfPBUV6gdHhmf9WUUrAYk2erTM0=",
-  "MapleMonoNormal-OTF": "sha256-EU4/dvUR68LaM/je41IyXTQyDxroJUTQ6GvkcaTHsSw=",
-  "MapleMonoNormal-TTF-AutoHint": "sha256-N7DM6nzYRi2zGXMlvc9FmwcWMLvC1bq1AULzsZu0c9E=",
-  "MapleMonoNormal-TTF": "sha256-HRy0W3srGzO54/VxFk+7q6m0iXFHcii47+Tcxz2RkzI=",
-  "MapleMonoNormal-Variable": "sha256-CE1XGv0AlbXRW9uRzXKN4pcQHqK4gtoOQyYLM3S4QZo=",
-  "MapleMonoNormal-Woff2": "sha256-tUvhscxn9r8P8DSJPMRmmUhIB7Owv5fI3fYCYP3CWtg=",
-  "MapleMonoNormalNL-CN-unhinted": "sha256-XT7cnDJsjNm8OFPqnBWMargcaWo9nl77K+4+DHuYZ4w=",
-  "MapleMonoNormalNL-CN": "sha256-6okDLMwtXgIiHfSapwKPk7ZKSSxGTBHFzg5STmgTO9Q=",
-  "MapleMonoNormalNL-NF-CN-unhinted": "sha256-6xQPEAlMjEFb0BaTSqC/4QfCcZYD8uUYMDOgGVFqdrs=",
-  "MapleMonoNormalNL-NF-CN": "sha256-z1xQa89ex5M4fOnl30Ay0O+eVpuP5644OpRVwE4s8qo=",
-  "MapleMonoNormalNL-NF-unhinted": "sha256-7BBO3nUUxFf/Nd1CWBukNjGIhc5MmvB8R7B5V0nTJ6I=",
-  "MapleMonoNormalNL-NF": "sha256-yd8HUSmsTq2RdTNaK0gkh8WpPfuf93vMUD9SZOU415s=",
-  "MapleMonoNormalNL-OTF": "sha256-nNbOJeqWG55IXWmShMMb2YTrjQe5Yz5A0y2zwwV9irI=",
-  "MapleMonoNormalNL-TTF-AutoHint": "sha256-/Dpk7Hb7h/VCU5dHR8AyVrrJTGNHHB6OMY85eJNhMhU=",
-  "MapleMonoNormalNL-TTF": "sha256-ydFuYEgK8o57s67lK1ZAxwTBpuM7fHFGZamQh7YmZcI=",
-  "MapleMonoNormalNL-Variable": "sha256-KcWDxyp2/kdehiL3/eE1I33so+pR7iFl4zSsKSygsWE=",
-  "MapleMonoNormalNL-Woff2": "sha256-f5MaDdfaBgxeR0rGlBr6LrCqyPalZjc2ffUVarD24aw="
+  "MapleMono-CN-unhinted": "sha256-1By3JyHpnP5PvRp7DxgqATRX3kaqYSAY+STdAkaZ07k=",
+  "MapleMono-CN": "sha256-yx55ssI9/3cq41F4TvK4RFSmGzkg6bIL1dtL8gfkRy0=",
+  "MapleMono-NF-CN-unhinted": "sha256-q4hSKTLPQBXf/q723txZoipf7+zcxuWD2fzZl9pbfKw=",
+  "MapleMono-NF-CN": "sha256-r5E7YyKQU0iz9Q5Dl/7cNbOogNte/8znlpADBR3NPpQ=",
+  "MapleMono-NF-unhinted": "sha256-gkjWJgZgvhBmtevpDSUTFYLfg4PzjbHChN0fLcnStG4=",
+  "MapleMono-NF": "sha256-WQmLh8iV2HFjXTdoDogACuKysltVQoGVsijsWJ41+4k=",
+  "MapleMono-OTF": "sha256-7PR7hRrkABsAVkOZURr43JYVM5066d7VToVH1tGtPaE=",
+  "MapleMono-TTF-AutoHint": "sha256-yDtFoH3Nzqy9SZhqhitW9g8xyLl2VG+uoaPyuj26QDU=",
+  "MapleMono-TTF": "sha256-OjX48Gab7z3e2d8gjMRSam91cyEOE0gW6QhKiYEnHXU=",
+  "MapleMono-Variable": "sha256-ueV2d8xOwGnOF4vZZdZs0UvSbBLjfYnXhv+Vkzm/jJM=",
+  "MapleMono-Woff2": "sha256-XjjoOwB+cVfCU8P1fApvgEFTePSFnUPrPPSx2FgAFoE=",
+  "MapleMonoNL-CN-unhinted": "sha256-gL9tuJILKZnZAOCPnlAx92hrrrctvbgIkfLBrpzsYG8=",
+  "MapleMonoNL-CN": "sha256-/Vpcmg3MBLNWta2pe5Imac7AnUfzLHiGq+PLLam0NkM=",
+  "MapleMonoNL-NF-CN-unhinted": "sha256-bTCsaUJyaltTEXyC5rN4FErAKmKo5rKHArlh24Y5Csk=",
+  "MapleMonoNL-NF-CN": "sha256-YQPTpz0Ald5rNOcJ8+yvEUfjWrdxfAMGjgfAuwqO+i4=",
+  "MapleMonoNL-NF-unhinted": "sha256-a3HytphxXBmdYH+nKbvEcqKYwQcvW1xRX3ykBX/OYAk=",
+  "MapleMonoNL-NF": "sha256-9rLG0ZgcozhylEnboMrwe6BXUe3R1LR0tG17MWs8DbM=",
+  "MapleMonoNL-OTF": "sha256-BZ4gVgTqrvxm8ECuwY9w7WLawY5Fq01g4DhHIUZD7wU=",
+  "MapleMonoNL-TTF-AutoHint": "sha256-rY2oGaoCVK84agd+OaNHZXqoxu/1WF4mEx9jcyGiq38=",
+  "MapleMonoNL-TTF": "sha256-L39wKhIc2RB1GEnd529DHYGlvhYYUH9XJGBtMUcCi4g=",
+  "MapleMonoNL-Variable": "sha256-v8LYpGBQ6Nc9p8CaWbrawexuvSz/Z4NUj5AFzlQluE8=",
+  "MapleMonoNL-Woff2": "sha256-7mjuolU/srX/+6abV+y15bpd1hMnhUhckA4+aA7X0iE=",
+  "MapleMonoNormal-CN-unhinted": "sha256-Sw23bRf9ED1lSGIoegf4O3xUeZFyixRRIq2kIB/Zqo0=",
+  "MapleMonoNormal-CN": "sha256-DulVez9MlFZLZnpF7p+yKBj4gNh78XBofHs9AVHFhMs=",
+  "MapleMonoNormal-NF-CN-unhinted": "sha256-pP+Bq2LsS+uwp+vNA1KJ/txVGKTy9j3JeBQfZ9GfGBw=",
+  "MapleMonoNormal-NF-CN": "sha256-JK6xTtdW14sRLmaS6gLGaeFq+qDwHnv9uzfS5j+kX6c=",
+  "MapleMonoNormal-NF-unhinted": "sha256-bjAfckcoVuGy8vkdJSKka0G2rgwUyY7IIDLb/B2CC8k=",
+  "MapleMonoNormal-NF": "sha256-3xwaXueEwooa0iiuEzXTu4I5rEg9udt/O6mGEE4Gl3I=",
+  "MapleMonoNormal-OTF": "sha256-aVSCsamEDYfh+yU2e7R4zcULFWYQX7q1QC1KoA87sPo=",
+  "MapleMonoNormal-TTF-AutoHint": "sha256-1MeM5hxkmVoM58MGY14xsCfveFETEJrL2amWf5yHeyI=",
+  "MapleMonoNormal-TTF": "sha256-OUuyK1d+L+PQmHeNSxe77ly7c833FTYyULuEe9cbh38=",
+  "MapleMonoNormal-Variable": "sha256-1ud9zOHF1oY2OS/U13pCLnRgLDH0Zd5j1eIiMB/F9jc=",
+  "MapleMonoNormal-Woff2": "sha256-MZcyS34l1rw+d9wNWXjxmm1kmjsvTLgwisPGDLkR5Dw=",
+  "MapleMonoNormalNL-CN-unhinted": "sha256-pUPwGnmNaz8DZ7EiEBuc77FpCgB+mA3ueZXl0I5ynUU=",
+  "MapleMonoNormalNL-CN": "sha256-IOMfTCGI4tqFGQSKkrPMBBPrAuO7lgxflKx8Za0Kni0=",
+  "MapleMonoNormalNL-NF-CN-unhinted": "sha256-G9a0vjBi5u8rSqpE4ETQXvpFAa/TxCNnhCFUvbA2fQs=",
+  "MapleMonoNormalNL-NF-CN": "sha256-r4CCxITLEQPabC76S3b0A/40L5o6yB/2ZbjGxmwviGM=",
+  "MapleMonoNormalNL-NF-unhinted": "sha256-30H37xTIqrjHNhjzyEcffdlO+ysbAolCPVTjJG3QIus=",
+  "MapleMonoNormalNL-NF": "sha256-OmZHjJaa0334tHz2fAZPxNQ6/a03bMcbScCdGMDXGeQ=",
+  "MapleMonoNormalNL-OTF": "sha256-WdtNGfp/kUZIUjsEovVc4TXALObDFibSN/thhDlcLfU=",
+  "MapleMonoNormalNL-TTF-AutoHint": "sha256-mxh+2EXBoaZWKywmSRSiRaMUU53Z67MJwjilZUnJ6As=",
+  "MapleMonoNormalNL-TTF": "sha256-XbJKKE0tBOUnp3WkfUGBaesdEWWBj/VGWVNLwGt9Yec=",
+  "MapleMonoNormalNL-Variable": "sha256-+nQjxTd6WH0gCCCUMa4Wr6pJzufddcpwxsf4YyykhLk=",
+  "MapleMonoNormalNL-Woff2": "sha256-b9bIZoZX1LVfEIoRXln6eggXV/KfWZ6/wwqFWLhXJb8="
 }
