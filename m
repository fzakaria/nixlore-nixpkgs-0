From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.ggpol: remark as broken
Date: Wed, 04 Mar 2026 20:07:55 +0000
Message-ID: <496673.patch.2af097fa5d9c@nixpkgs.nixlore.dev>
In-Reply-To: <496673@nixpkgs.nixlore.dev>
References: <496673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496673/commits/2af097fa5d9cf5410522e16db200eeaf7b672b15
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index c1f411130d5f..335b57f7018d 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -157220,7 +157220,7 @@
       "version": "0.0.7",
       "sha256": "11xr26kwmkjjb51wm44ydv0vcinc6k6faqwx4s2faj4iwidlys1m",
       "depends": ["dplyr", "ggplot2", "glue", "gtable", "plyr", "rlang", "tibble"],
-      "broken": false
+      "broken": true
     },
     "ggseas": {
       "name": "ggseas",
