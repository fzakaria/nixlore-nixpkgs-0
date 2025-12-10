From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams.ci: remove wolfgangwalther
Date: Wed, 10 Dec 2025 19:59:29 +0000
Message-ID: <469692.patch.7f5e5917b83a@nixpkgs.nixlore.dev>
In-Reply-To: <469692@nixpkgs.nixlore.dev>
References: <469692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469692/commits/7f5e5917b83a4a95d949c1803625839ce24ae32f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't achieve everything I had hoped for, but certainly GHA CI is in
a better state than half a year ago.

It makes no sense to have Philip as a single point of failure, so I just
added all members as maintainers - we are all committers anyway, there
is no point in making a difference here.
---
 maintainers/github-teams.json | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 578c91d2008b..38312a0b760a 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -726,13 +726,11 @@
     "id": 13362067,
     "maintainers": {
       "philiptaron": 43863,
-      "wolfgangwalther": 9132420
-    },
-    "members": {
       "MattSturgeon": 5046562,
       "Mic92": 96200,
       "zowoq": 59103226
     },
+    "members": {},
     "name": "Nixpkgs CI"
   },
   "nixpkgs-core": {
