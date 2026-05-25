From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] rPackages.prospectr: fix hash
Date: Mon, 25 May 2026 00:23:15 +0000
Message-ID: <523821.patch.ee7a29379ba7@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/ee7a29379ba731543c03697645792a95117a92ad
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index d74ff2efe18d..e28d98b91649 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -109228,7 +109228,7 @@
     "prospectr": {
       "name": "prospectr",
       "version": "0.2.8",
-      "sha256": "0hwiwlhz994mrhxr8billcrrpg79zl7b8hijfkxlb0sx2rvidy0l",
+      "sha256": "1vfmsl8s601ak3brikhk682wgf9axzxj7b93lqixss7q094ch8hn",
       "depends": ["Rcpp", "RcppArmadillo", "foreach", "iterators", "lifecycle", "mathjaxr"]
     },
     "protHMM": {
