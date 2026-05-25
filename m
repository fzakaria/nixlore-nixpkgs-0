From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] rPackages.survivalsvm: fixed build
Date: Mon, 25 May 2026 00:23:01 +0000
Message-ID: <523821.patch.06437cadfd58@nixpkgs.nixlore.dev>
In-Reply-To: <523821@nixpkgs.nixlore.dev>
References: <523821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523821/commits/06437cadfd5818bcd94296e3e7b4170d88d8c047
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 816be9b10615..b484d2dc5ba3 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -130804,7 +130804,7 @@
     "survivalsvm": {
       "name": "survivalsvm",
       "version": "0.0.6",
-      "sha256": "0ypbzlzpfkgfdpyk8bj0fgj8ay1qm2c4j78assa8pmxs2gx8yjl0",
+      "sha256": "180nd700iv50rfkzpdd1yxpg6fz1sc7j08rssap578ckc9lh6fr6",
       "depends": ["Hmisc", "Matrix", "kernlab", "pracma", "survival"]
     },
     "survivoR": {
