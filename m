From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] rPackages.GOCompare: fix hash
Date: Tue, 02 Jun 2026 14:28:18 +0000
Message-ID: <527156.patch.22ffe0a4bacd@nixpkgs.nixlore.dev>
In-Reply-To: <527156@nixpkgs.nixlore.dev>
References: <527156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527156/commits/22ffe0a4bacd77cec52cd274712694498215fb2d
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 89815ee7ad36..61d5ec8a5bef 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -13732,7 +13732,7 @@
     "GOCompare": {
       "name": "GOCompare",
       "version": "1.0.2.2",
-      "sha256": "05kwdsh0mynavdwmm95vbsx4sy81814ml3fjmk2d3l9y862lmnjk",
+      "sha256": "1ryp1cbd8ix1vkc1zxn76xk84xapxxbd58m8bj7y3bfn072npjyl",
       "depends": ["ape", "ggplot2", "ggrepel", "igraph", "mathjaxr", "stringr", "vegan"]
     },
     "GOFShiny": {
