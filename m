From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.metan: fixed build
Date: Wed, 27 May 2026 08:26:06 +0000
Message-ID: <524733.patch.b1213ef1de26@nixpkgs.nixlore.dev>
In-Reply-To: <524733@nixpkgs.nixlore.dev>
References: <524733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524733/commits/b1213ef1de26103c423fc8a3d997d4ae7e459ea1
X-GitHub-Login: b-rodrigues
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
