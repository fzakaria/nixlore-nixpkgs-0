From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.survivalsvm: fixed build
Date: Wed, 27 May 2026 09:52:15 +0000
Message-ID: <524767.patch.3968b05e5c34@nixpkgs.nixlore.dev>
In-Reply-To: <524767@nixpkgs.nixlore.dev>
References: <524767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524767/commits/3968b05e5c34a00e2d1b9e43294fc198ec15ec2c
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 3adabbd6dade..004664ba51d5 100644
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
