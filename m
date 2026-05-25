From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] rPackages.metan: fixed build
Date: Mon, 25 May 2026 00:22:59 +0000
Message-ID: <523821.patch.2ad1656d06fa@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/2ad1656d06fa9cf0d56b5069b505454ec5b39a09
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 3adabbd6dade..816be9b10615 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -92476,7 +92476,7 @@
     "metan": {
       "name": "metan",
       "version": "1.19.0",
-      "sha256": "1l63rcr1wn2dvl26cmfn2q8yk6mhg84zcz0l5wla4ii6dmlz002r",
+      "sha256": "1r0bcjkg1pjiysx2p7b392var71afz8rxgsbxhc800i2v9da0v5m",
       "depends": ["GGally", "dplyr", "ggforce", "ggplot2", "ggrepel", "lme4", "lmerTest", "magrittr", "mathjaxr", "patchwork", "purrr", "rlang", "tibble", "tidyr", "tidyselect"]
     },
     "metanetwork": {
