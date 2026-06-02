From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] rPackages.aglm: fix hash
Date: Tue, 02 Jun 2026 14:28:21 +0000
Message-ID: <527156.patch.4d6b55a1c904@nixpkgs.nixlore.dev>
In-Reply-To: <527156@nixpkgs.nixlore.dev>
References: <527156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527156/commits/4d6b55a1c904e623a4649d95cf161ca4ff661674
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index c418fb36e3ad..927f1f184d60 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -42802,7 +42802,7 @@
     "aglm": {
       "name": "aglm",
       "version": "0.4.1",
-      "sha256": "00arvqa7mgx13qk509amdqp9vlv37xlrr0jfz3pqqcsz13z6g4pc",
+      "sha256": "10q8j2hnzad10aay3wr3dkl3mjgvy1wypdf95f55ps7c3kar4sfc",
       "depends": ["assertthat", "glmnet", "mathjaxr"]
     },
     "agop": {
