From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] rPackages.robust2sls: fix hash
Date: Tue, 02 Jun 2026 14:28:28 +0000
Message-ID: <527156.patch.6f46fbd12c3c@nixpkgs.nixlore.dev>
In-Reply-To: <527156@nixpkgs.nixlore.dev>
References: <527156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527156/commits/6f46fbd12c3c4ab22e2ba0bb4cd60c429b1d2262
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 3dee87b29460..29c1131a2ca1 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -117670,7 +117670,7 @@
     "robust2sls": {
       "name": "robust2sls",
       "version": "0.2.3",
-      "sha256": "1c6snijxijc3pkfi2372xvif3yd0716dkcxcdfwba6ajzxa1rm3x",
+      "sha256": "0sizp63ygqigavcs55n6a5lpk3qskx2sk2sl6wjbrjan8v4dj29n",
       "depends": ["MASS", "exactci", "foreach", "ivreg", "mathjaxr", "pracma"]
     },
     "robustDA": {
