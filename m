From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ci/github-script/commits: add comment about --creation-factor
Date: Thu, 17 Jul 2025 10:12:44 +0000
Message-ID: <426053.patch.4ff7ede9c2d7@nixpkgs.nixlore.dev>
In-Reply-To: <426053@nixpkgs.nixlore.dev>
References: <426053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426053/commits/4ff7ede9c2d7f5327263f71ddd6bc7e788fb7875
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84925b35c4c394ab244e8ef89874cc850de237a9)
---
 ci/github-script/commits.js | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 99e969591045..f64299c49886 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -71,6 +71,7 @@ module.exports = async function ({ github, context, core }) {
         'range-diff',
         '--no-color',
         '--no-notes',
+        // 100 means "any change will be reported"; 0 means "no change will be reported"
         '--creation-factor=100',
         `${original_sha}~..${original_sha}`,
         `${sha}~..${sha}`,
